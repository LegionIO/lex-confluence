# frozen_string_literal: true

require 'spec_helper'
require 'webmock/rspec'
require_relative '../../../../lib/legion/extensions/confluence/spaces/runners/spaces'

RSpec.describe Legion::Extensions::Confluence::Spaces::Runners::Spaces do
  let(:settings) do
    {
      confluence_base_url: 'https://example.atlassian.net/wiki',
      confluence_api_token: 'test-token'
    }
  end
  let(:runner) { Class.new { extend Legion::Extensions::Confluence::Spaces::Runners::Spaces } }

  describe '#list_spaces' do
    it 'returns a hash with a list of spaces' do
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/spaces')
        .to_return(status: 200, body: '{"results": [{"id": "123", "name": "Engineering"}], "_links": {}}', headers: { 'Content-Type' => 'application/json' })

      result = runner.list_spaces(settings: settings)
      expect(result).to be_a(Hash)
      expect(result[:spaces]).to eq([{ id: '123', name: 'Engineering' }])
    end
  end

  describe '#get_space' do
    it 'returns a hash with space metadata' do
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/spaces/123')
        .to_return(status: 200, body: '{"id": "123", "name": "Engineering", "description": "Eng space"}', headers: { 'Content-Type' => 'application/json' })

      result = runner.get_space(settings: settings, space_id: '123')
      expect(result).to be_a(Hash)
      expect(result[:name]).to eq('Engineering')
    end
  end
end
