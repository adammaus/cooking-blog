---
layout: page
title: Tags
permalink: /tags/
---
{% assign tags = site.tags | sort %}
<ul class="tag-list">
{%- for tag in tags %}
  {%- assign tag_slug = tag[0] | slugify %}
  <li><a href="{{ '/tag/' | append: tag_slug | append: '/' | relative_url }}">{{ tag[0] }}</a> ({{ tag[1].size }})</li>
{%- endfor %}
</ul>
