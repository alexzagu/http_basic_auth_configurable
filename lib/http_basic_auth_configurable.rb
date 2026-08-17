# frozen_string_literal: true

require "active_support/concern"
require "action_controller/metal/http_authentication"

module HttpBasicAuthConfigurable
  extend ActiveSupport::Concern

  included do
    class_attribute :http_basic_auth_username
    class_attribute :http_basic_auth_password
    class_attribute :http_basic_auth_realm
    class_attribute :http_basic_auth_message
    class_attribute :http_basic_auth_enabled, default: true

    before_action :authenticate_by_http_basic
  end

  private

  def authenticate_by_http_basic
    return unless http_basic_auth_enabled?
    return head :unauthorized unless http_basic_auth_configured?
    http_basic_authenticate_or_request_with(**http_basic_auth_values)
  end

  def http_basic_auth_enabled?
    http_basic_auth_enabled
  end

  def http_basic_auth_configured?
    http_basic_auth_credentials.values.all?(&:present?)
  end

  def http_basic_auth_credentials
    {
      name: http_basic_auth_username,
      password: http_basic_auth_password
    }.transform_values(&:presence)
  end

  def http_basic_auth_options
    {
      realm: http_basic_auth_realm,
      message: http_basic_auth_message
    }.transform_values(&:presence)
  end

  def http_basic_auth_values
    http_basic_auth_credentials.merge(http_basic_auth_options)
  end
end
