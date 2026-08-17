# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)

require "http_basic_auth_configurable"
require "minitest/autorun"
require "action_controller"
require "action_dispatch"

# Global route set for dummy controllers in tests
TestRoutes = ActionDispatch::Routing::RouteSet.new
