#!/usr/bin/env ruby
# Creates a _tag_pages/<slug>.md stub for every tag used in _posts that
# doesn't have one yet, so each tag gets a page at /tag/<slug>/ (the same
# address WordPress used). Run from the repo root after adding posts:
#
#   ruby scripts/make-tag-pages.rb
require "yaml"
require "date"
require "fileutils"

def slugify(name)
  name.downcase.gsub(/[^a-z0-9]+/, "-").gsub(/\A-|-\z/, "")
end

tags = Dir["_posts/*.md"].flat_map do |path|
  front = File.read(path, encoding: "UTF-8")[/\A---\s*\n(.*?)\n---/m, 1]
  data = front ? YAML.safe_load(front, permitted_classes: [Date, Time]) : {}
  Array(data && data["tags"])
end.uniq

FileUtils.mkdir_p("_tag_pages")
created = 0
tags.sort.each do |tag|
  path = "_tag_pages/#{slugify(tag)}.md"
  next if File.exist?(path)
  File.write(path, "---\ntag: #{tag.to_s.inspect}\ntitle: #{tag.to_s.inspect}\n---\n")
  created += 1
end
puts "#{tags.size} tags, #{created} new tag pages"
