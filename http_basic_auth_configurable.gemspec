# frozen_string_literal: true

require_relative "lib/http_basic_auth_configurable/version"

Gem::Specification.new do |spec|
  spec.name = "http_basic_auth_configurable"
  spec.version = HttpBasicAuthConfigurable::VERSION
  spec.authors = ["Alejandro Zamudio"]
  spec.email = ["alex.zamudio88@gmail.com"]

  spec.summary = "A simple, Rails-specific, configuration-driven concern to enable HTTP basic authentication for any controller or hierarchy of controllers."
  spec.description = "Instead of statically enabling basic auth on your controller by calling http_basic_authenticate_with, include HttpBasicAuthConfigurable in your controller, which allows you to configure basic auth through class attributes. This is particularly useful in certain use cases, such as allowing a host app to configure basic auth for a Rails engine it includes but doesn't control."
  spec.homepage = "https://github.com/alexzagu/http_basic_auth_configurable"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/alexzagu/http_basic_auth_configurable"
  spec.metadata["changelog_uri"] = "https://github.com/alexzagu/http_basic_auth_configurable/blob/main/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile .gitignore test/ .standard.yml])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Uncomment to register a new dependency of your gem
  # spec.add_dependency "example-gem", "~> 1.0"

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html
end
