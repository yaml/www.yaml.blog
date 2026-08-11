R := https://github.com/makeplus/makes
M := .cache/makes
$(shell [ -d '$M' ] || git clone -q $R '$M')

include $M/init.mk

PYTHON-VENV := $(ROOT)/.venv

include $M/python.mk
include $M/typos.mk
include $M/clean.mk
include $M/shell.mk

export UV_CACHE_DIR := $(ROOT)/.cache/uv
export NO_MKDOCS_2_WARNING := 1

REPO ?= git@github.com:yaml/www.yaml.blog
PUBLISH-BRANCH ?= gh-pages
PORT ?= 8000

MAKES-CLEAN := site
MAKES-REALCLEAN := $(PYTHON-VENV)

.PHONY: build site serve publish lint

default:: site

build: site

site: $(PYTHON-VENV)
	mkdocs build --strict -d $@

serve: $(PYTHON-VENV)
	mkdocs serve -a 127.0.0.1:$(PORT)

publish: lint site
	cd site && \
	  git init -q && \
	  git add -A && \
	  git commit -q -m 'Deploy to production' && \
	  git push -f $(REPO) HEAD:$(PUBLISH-BRANCH)
	$(RM) -r site

lint: $(TYPOS)
	typos
