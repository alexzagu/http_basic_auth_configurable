# frozen_string_literal: true

require "test_helper"

class ProtectedController < ActionController::Base
  include HttpBasicAuthConfigurable

  def index
    render plain: "Authorized Content"
  end
end

class TestHttpBasicAuthConfigurable < ActionController::TestCase
  tests ProtectedController

  def setup
    @routes = TestRoutes
    @routes.draw do
      get "index", to: "protected#index"
    end
  end

  test "skips authentication for disabled basic auth" do
    with_http_basic_auth(enabled: false, user: "test", password: "secret") do
      get :index
      assert_response :ok
      assert_equal "Authorized Content", response.body
    end
  end

  test "fails authentication for enabled but unconfigured basic auth" do
    with_http_basic_auth do
      set_auth_header("test", "secret")
      get :index
      assert_response :unauthorized
    end
  end

  test "fails authentication without credentials" do
    with_http_basic_auth(user: "test", password: "secret", realm: "protected area", message: "you shall not pass!") do
      get :index
      assert_response :unauthorized
      assert_includes response.headers["WWW-Authenticate"], 'Basic realm="protected area"'
      assert_equal "you shall not pass!", response.body
    end
  end

  test "fails authentication with wrong credentials" do
    with_http_basic_auth(user: "test", password: "secret") do
      set_auth_header("wrong", "wrong")
      get :index
      assert_response :unauthorized
    end
  end

  test "authenticates with correct credentials" do
    with_http_basic_auth(user: "test", password: "secret") do
      set_auth_header("test", "secret")
      get :index
      assert_response :ok
      assert_equal "Authorized Content", response.body
    end
  end

  private

  def with_http_basic_auth(enabled: true, user: nil, password: nil, realm: nil, message: nil)
    previous_enabled, ProtectedController.http_basic_auth_enabled = ProtectedController.http_basic_auth_enabled, enabled
    previous_user, ProtectedController.http_basic_auth_username = ProtectedController.http_basic_auth_username, user
    previous_password, ProtectedController.http_basic_auth_password = ProtectedController.http_basic_auth_password, password
    previous_realm, ProtectedController.http_basic_auth_realm = ProtectedController.http_basic_auth_realm, realm
    previous_message, ProtectedController.http_basic_auth_message = ProtectedController.http_basic_auth_message, message
    yield
  ensure
    ProtectedController.http_basic_auth_enabled = previous_enabled
    ProtectedController.http_basic_auth_username = previous_user
    ProtectedController.http_basic_auth_password = previous_password
    ProtectedController.http_basic_auth_realm = previous_realm
    ProtectedController.http_basic_auth_message = previous_message
  end

  def set_auth_header(user, password)
    request.headers["Authorization"] = ActionController::HttpAuthentication::Basic.encode_credentials(user, password)
  end
end
