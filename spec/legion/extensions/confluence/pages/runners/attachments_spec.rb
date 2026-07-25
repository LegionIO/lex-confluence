# frozen_string_literal: true

require 'spec_helper'
require 'webmock/rspec'
require_relative '../../../../lib/legion/extensions/confluence/pages/runners/attachments'

RSpec.describe Legion::Extensions::Confluence::Pages::Runners::Attachments do
  let(:settings) { { confluence_base_url: 'https://example.atlassian.net/wiki', confluence_api_token: 'token' } }
  let(:runner) { Class.new { extend Legion::Extensions::Confluence::Pages::Runners::Attachments } }

  describe '#list_attachments' do
    it 'returns a hash with attachment results' do
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/pages/page123/attachments')
        .to_return(status: 200, body: '{"results": [{"id": "att123", "title": "Image.png"}], "_links": {}}', headers: { 'Content-Type' => 'application/json' })

      result = runner.list_attachments(settings: settings, page_id: 'page123')
      expect(result).to be_a(Hash)
      expect(result[:attachments]).to eq([{ id: 'att123', title: 'Image.png' }])
    end
  end

  describe '#upload_attachment' do
    it 'returns a hash with upload status' do
      stub_request(:post, 'https://example.atlassian.net/wiki/rest/api/v2/pages/page123/attachments')
        .to_return(status: 201, body: '{"id": "att123"}', headers: { 'Content-Type' => 'application/json' })

      result = runner.upload_attachment(settings: settings, page_id: 'page123', file_path: '/tmp/test.png')
      expect(result).to be_a(Hash)
      expect(result[:status]).to eq('uploaded')
    end
  end
end
