# frozen_string_literal: true

require 'spec_helper'
require 'webmock/rspec'
require_relative '../../../../lib/legion/extensions/confluence/client'

RSpec.describe Legion::Extensions::Confluence::Client do
  let(:settings) do
    {
      confluence_base_url: 'https://example.atlassian.net/wiki',
      confluence_api_token: 'test-token'
    }
  end
  let(:client) { described_class.new(settings: settings) }

  describe '#request' do
    it 'executes a successful GET request and parses JSON' do
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/pages')
        .to_return(status: 200, body: '{"results": []}', headers: { 'Content-Type' => 'application/json' })

      result = client.request(:get, '/rest/api/v2/pages')
      expect(result).to eq({ results: [] })
    end

    it 'raises Legion::Extensions::Confluence::Error on 404' do
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/pages/nonexistent')
        .to_return(status: 404, body: 'Not Found')

      expect { client.request(:get, '/rest/api/v2/pages/nonexistent') }.to raise_error(Legion::Extensions::Confluence::Error, /404/)
    end

    it 'raises Legion::Extensions::Confluence::Error on 429' do
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/pages')
        .to_return(status: 429, body: 'Too Many Requests')

      expect { client.request(:get, '/rest/api/v2/pages') }.to raise_error(Legion::Extensions::Confluence::Error, /429/)
    end

    it 'handles generic 500 errors' do
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/pages')
        .to_return(status: 500, body: 'Internal Server Error')

      expect { client.request(:get, '/rest/api/v2/pages') }.to raise_error(Legion::Extensions::Confluence::Error, /500/)
    end
  end
end
