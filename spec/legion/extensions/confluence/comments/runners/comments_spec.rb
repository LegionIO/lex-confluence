# frozen_string_literal: true

require 'spec_helper'
require 'webmock/rspec'
require_relative '../../../../lib/legion/extensions/confluence/comments/runners/comments'

RSpec.describe Legion::Extensions::Confluence::Comments::Runners::Comments do
  let(:settings) { { confluence_base_url: 'https://example.atlassian.net/wiki', confluence_api_token: 'token' } }
  let(:runner) { Class.new { extend Legion::Extensions::Confluence::Comments::Runners::Comments } }

  describe '#list_comments' do
    it 'returns a hash with comments' do
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/pages/page123/comments')
        .to_return(status: 200, body: '{"results": [{"id": "com123", "body": {"storage": {"value": "Nice!"}}}], "_links": {}}', headers: { 'Content-Type' => 'application/json' })

      result = runner.list_comments(settings: settings, page_id: 'page123')
      expect(result).to be_a(Hash)
      expect(result[:comments]).to eq([{ id: 'com123', body: { storage: { value: 'Nice!' } } }])
    end
  end

  describe '#create_comment' do
    it 'returns a hash with created status' do
      stub_request(:post, 'https://example.atlassian.net/wiki/rest/api/v2/pages/page123/comments')
        .to_return(status: 201, body: '{"id": "com456"}', headers: { 'Content-Type' => 'application/json' })

      result = runner.create_comment(settings: settings, page_id: 'page123', body: 'Great post!')
      expect(result).to be_a(Hash)
      expect(result[:id]).to eq('com456')
    end
  end
end
