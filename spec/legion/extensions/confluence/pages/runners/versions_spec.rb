# frozen_string_literal: true

require 'spec_helper'
require 'webmock/rspec'
require_relative '../../../../lib/legion/extensions/confluence/pages/runners/versions'

RSpec.describe Legion::Extensions::Confluence::Pages::Runners::Versions do
  let(:settings) { { confluence_base_url: 'https://example.atlassian.net/wiki', confluence_api_token: 'token' } }
  let(:runner) { Class.new { extend Legion::Extensions::Confluence::Pages::Runners::Versions } }

  describe '#get_versions' do
    it 'returns a hash with version results' do
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/pages/page123/versions')
        .to_return(status: 200, body: '{"results": [{"number": 1}], "_links": {}}', headers: { 'Content-Type' => 'application/json' })

      result = runner.get_versions(settings: settings, page_id: 'page123')
      expect(result).to be_a(Hash)
      expect(result[:versions]).to eq([{ number: 1 }])
    end
  end
end
