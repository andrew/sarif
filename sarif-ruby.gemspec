# frozen_string_literal: true

require_relative "lib/sarif/version"

Gem::Specification.new do |spec|
  spec.name = "sarif-ruby"
  spec.version = Sarif::VERSION
  spec.authors = ["Andrew Nesbitt"]
  spec.email = ["andrewnez@gmail.com"]

  spec.summary = "Ruby SDK for SARIF (Static Analysis Results Interchange Format)"
  spec.description = "A Ruby library for creating, reading, and manipulating SARIF 2.1.0 files. SARIF is an OASIS standard format for the output of static analysis tools."
  spec.homepage = "https://github.com/andrew/sarif"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"

  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).select do |f|
      File.file?(f) &&
        f != gemspec &&
        !f.start_with?(*%w[bin/ Gemfile .gitignore test/ .github/ tmp/ tasks/])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]
end
