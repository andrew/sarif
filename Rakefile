# frozen_string_literal: true

require "bundler/gem_tasks"
require "minitest/test_task"

Dir.glob("tasks/**/*.rake").each { |r| load r }

Minitest::TestTask.create

task default: :test
