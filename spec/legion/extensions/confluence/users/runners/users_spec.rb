# frozen_string_literal: true

require 'spec_helper'
require 'webmock/rspec'
require_relative '../../../../lib/legion/extensions/confluence/users/runners/users'

RSpec.describe Legion::Extensions::Confluence::Users::Runners::Users do
  let(:settings) { { confluence_base_url: 'https://example.atlassian.net/wiki', confluence_api_token: 'token' } }
  let(:runner) { Class.new { extend Legion::Extensions::Confluence::Users::Runners::Users } }

  describe '#get_user' do
    it 'returns a hash with user profile' do
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/users/user123')
        .to_return(status: 200, body: '{"id": "user123", "displayName": "John Doe", "email": "john@example.com"}', headers: { 'Content-Type' => 'application/json' })

      result = runner.get_user(settings: settings, user_id: 'user123')
      expect(result).to be_a(Hash)
      expect(result[:display_name]).to eq('John Doe')
    end
  end

  describe '#search_users' do
    it 'returns a hash with list of users' do
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/users?query=John')
        .to_return(status: 200, body: '{"results": [{"id": "user123", "displayName": "John Doe"}], "_links": {}}', headers: { 'Content-Type' => 'application/json' })

      result = runner.search_users(settings: settings, query: 'John')
      expect(result).to be_a(Hash)
      expect(result[:users]).to eq([{ id: 'user123', displayName: 'John Doe' }])
    end
  end
end
