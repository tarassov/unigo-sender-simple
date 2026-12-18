# frozen_string_literal: true

module Unigo
  module Sender
    class Configuration
      SETTINGS = [
        :adapter,
        :connection_open_timeout,
        :connection_timeout,
        :enable_logging,
        :lang,
        :api_key,
        :host,
        :api_key_in_params,
      ].freeze
      private_constant :SETTINGS

      attr_accessor(*SETTINGS)

      def initialize
        @adapter = Faraday.default_adapter
        @connection_open_timeout = 20
        @connection_timeout = 20
        @enable_logging = false
        @lang = "ru"
        @host = "go1.unisender.ru"
        @api_key_in_params = false
      end

      def with_overrides(overrides)
        snapshot = dup
        SETTINGS.each do |setting|
          value = overrides.fetch(setting) { public_send(setting) }
          value = value.dup.freeze if value.is_a?(String)
          snapshot.public_send("#{setting}=", value)
        end
        snapshot.freeze
      end
    end
  end
end
