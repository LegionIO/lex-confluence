# frozen_string_literal: true

require 'legion/extensions/confluence/client'
require 'legion/extensions/confluence/version'

module Legion
  module Extensions
    module Confluence
      def self.data_required?
        true
      end

      def self.cache_required?
        true
      end

      def self.crypt_required?
        true
      end

      def self.vault_required?
        false
      end

      def self.llm_required?
        false
      end

      def self.json_required?
        true
      end

      def self.logging_required?
        true
      end

      def self.settings_required?
        true
      end

      def self.transport_required?
        true
      end
    end
  end
end
