# Serving the site
1. Run: $ bundle exec jekyll serve
	a. This will usually serve at: http://127.0.0.1:4000/
	b. Changes to files are picked up automatically, except `_config.yml`: restart the server after editing it.

# Resources
* https://devhints.io/jekyll
* https://github.com/jekyll/minima

# Installation
1. Install Ruby and Bundler
2. Install Jekyll
	1. $ bundle init
	2. $ bundle config set --local path 'vendor/bundle'
	3. $ bundle add jekyll
3. Add Jekyll site: $ bundle exec jekyll new --force --skip-bundle .
4. Install dependencies: $ bundle install
5. Run commands under "Serving the site"

# Adding a recipe
Each recipe is one Markdown file in `_posts/`, named `YYYY-MM-DD-recipe-name.md`. The URL comes from the title only (e.g. `/mu-shu-spring-rolls/`), set by `permalink: /:title/` in `_config.yml`. Copying an existing post is the easiest start.

## Photo path
Save the photo as:

```
assets/posts/<post file name without .md>/picture.jpg
```

For example, `_posts/2024-02-11-mu-shu-spring-rolls.md` uses `assets/posts/2024-02-11-mu-shu-spring-rolls/picture.jpg`. The homepage finds thumbnails by this exact path, so a photo saved anywhere else won't show there (the post still shows without one). Photos are 800x800 squares.

## Post format
```
---
layout: post
title: Mu Shu Spring Rolls
date: 2024-02-11T08:39:06-06:00
excerpt: An easy dinner for a weekend night.
tags:
  - carrots
  - tofu
---
_An easy dinner for a weekend night._

**Makes 5-8 rolls**

## Ingredients
* 2 tbsp sesame oil, divided
* 1 package extra firm tofu, drained and cubed

## Directions
1. Heat a large skillet with 1 tbsp sesame oil over medium heat.
1. Add ginger and garlic and cook for 30 seconds, stirring constantly.

Adapted from [Source Name](https://example.com/recipe)

![Picture]({{ '/assets/posts/2024-02-11-mu-shu-spring-rolls/picture.jpg' | relative_url }})
```

* `excerpt` is the tagline in plain text. It shows on the homepage and is searched there.
* `tags` are mostly ingredients, lowercase and alphabetical. They appear on the post, on the Tags page (`tags.md`) and feed the homepage search.
* Keep a blank line between the tagline and the **Makes**/**Serves** line, or they render as one paragraph.
* Use `### Subheading` inside Ingredients or Directions for parts of a recipe (e.g. `### Crust`). The "Adapted from" line is optional.
* Always wrap internal links and images in `relative_url` as above.

# Site notes
* Hosted on GitHub Pages at https://cooking.adammaus.com (see `CNAME`).
* `_layouts/home.html` draws the homepage: photo cards plus the search-as-you-type box. `_layouts/post.html` adds the tag links to each post.
* Custom styles live in `assets/my-styles.css`. Browsers can cache CSS for up to 10 minutes after a deploy, so hard refresh if a style change seems missing.
