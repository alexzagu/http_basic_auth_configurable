# HttpBasicAuthConfigurable

[![Gem Version](https://badge.fury.io/rb/http_basic_auth_configurable.svg?icon=si%3Arubygems&icon_color=%23ff0000)](https://badge.fury.io/rb/http_basic_auth_configurable)
[![Ruby Style Guide](https://img.shields.io/badge/code_style-standard-brightgreen.svg)](https://github.com/standardrb/standard)

A simple configuration-driven concern to enable HTTP basic authentication for any controller or hierarchy of controllers.

## Why does this gem exists?

To allow the dynamic enablement and configuration of HTTP basic authentication for any given controller or hierarchy of controllers.

This dynamism is useful in cases where you want to outsource the enablement and configuration of basic auth on a controller to an external source. For example, a host app that is including a Rails engine and placing its routes behind basic auth.

## Installation

Install the gem and add to the application's Gemfile by executing:

```bash
bundle add http_basic_auth_configurable
```

If bundler is not being used to manage dependencies, install the gem by executing:

```bash
gem install http_basic_auth_configurable
```

## Usage

TODO: Write usage instructions here

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake test` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/alexzagu/http_basic_auth_configurable. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](https://github.com/alexzagu/http_basic_auth_configurable/blob/main/CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Code of Conduct

Everyone interacting in the HttpBasicAuthConfigurable project's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](https://github.com/alexzagu/http_basic_auth_configurable/blob/main/CODE_OF_CONDUCT.md).
