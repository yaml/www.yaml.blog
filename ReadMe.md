# The YAML Blog

The source for [yaml.blog](https://yaml.blog), a Material for MkDocs blog by
Ingy döt Net about all things YAML.

## Work locally

The Makefile uses [makeplus/makes](https://github.com/makeplus/makes) to install
Python, MkDocs and the site dependencies into this checkout.

```sh
make serve
```

Then open <http://127.0.0.1:8000>.

Build the production site with:

```sh
make site
```

Publish the generated site to the `gh-pages` branch with:

```sh
make publish
```

## Write a post

Add a Markdown file under `docs/blog/posts/` with this front matter:

```yaml
---
date: 2026-08-11
slug: a-short-stable-slug
authors: [ingydotnet]
categories: [YAML]
tags: [example]
---

# The post title
```

Put `<!-- more -->` after the introduction to set the excerpt shown on the
blog index and in the RSS feed.
