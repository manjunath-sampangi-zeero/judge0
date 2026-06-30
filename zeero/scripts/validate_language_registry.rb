#!/usr/bin/env ruby
# frozen_string_literal: true

require "yaml"

repo_root = File.expand_path("../..", __dir__)

require File.join(repo_root, "db/languages/active")

registry_path = File.join(repo_root, "zeero/languages.yml")
registry = YAML.load_file(registry_path)
languages = @languages.each_with_object({}) { |language, acc| acc[language[:id]] = language }

errors = []

registry.fetch("languages").each do |alias_name, spec|
  language_id = spec.fetch("judge0_language_id")
  language = languages[language_id]
  errors << "#{alias_name}: language id #{language_id} missing from db/languages/active.rb" unless language

  next unless spec["execution_mode"] == "project_zip"

  template = spec["template"]
  errors << "#{alias_name}: missing template path" unless template
  next unless template

  compile_path = File.join(repo_root, template, "compile")
  run_path = File.join(repo_root, template, "run")
  errors << "#{alias_name}: missing #{compile_path}" unless File.file?(compile_path)
  errors << "#{alias_name}: missing #{run_path}" unless File.file?(run_path)
end

duplicate_ids = @languages.group_by { |language| language[:id] }.select { |_id, items| items.length > 1 }
duplicate_ids.each_key { |id| errors << "duplicate language id #{id}" }

if errors.any?
  warn errors.join("\n")
  exit 1
end

puts "Validated #{registry.fetch("languages").size} Zeero language aliases."
