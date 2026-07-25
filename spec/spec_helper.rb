# frozen_string_literal: true

require 'webmock/rspec'
require 'faraday'
require 'legion/json'

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)

# Mocking necessary Legion core gems given we are in a standalone extension context
module Legion
  module JSON
    def self.load(json)
      return {} if json.nil? || json.empty?
      ::JSON.parse(json, symbolize_names: true)
    end
    def self.dump(obj)
      ::JSON.generate(obj)
    end
  end
end

RSpec.configure do |config|
  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end

  config.mock_with :rspec do |mocks|
    mocks.verify_partial_doubles = true
  end

  config.shared_context_metadata_behavior = :apply_to_host_groups
end
