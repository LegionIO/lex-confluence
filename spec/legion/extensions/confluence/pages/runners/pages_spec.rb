# frozen_string_literal: true

require 'spec_helper'
require 'webmock/rspec'
require 'legion/extensions/confluence/pages/runners/pages'

RSpec.describe Legion::Extensions::Confluence::Pages::Runners::Pages do
  let(:settings) do
    {
      confluence_base_url: 'https://example.atlassian.net/wiki',
      confluence_api_token: 'test-token'
    }
  end
  let(:runner) { Class.new { extend Legion::Extensions::Confluence::Pages::Runners::Pages } }

  describe '#create_page' do
    it 'returns a hash with the created page id' do
      stub_request(:post, 'https://example.atlassian.net/wiki/rest/api/v2/pages')
        .to_return(status: 201, body: '{"id": "page123", "title": "New Page"}', headers: { 'Content-Type' => 'application/json' })

      result = runner.create_page(settings: settings, title: 'New Page', space_id: 'space123', content: '<p>Hello</p>')
      expect(result).to be_a(Hash)
      expect(result[:id]).to eq('page123')
      expect(result[:status]).to eq('created')
    end
  end

  describe '#get_page' do
    it 'returns a hash with page content' do
      # Use .with(query: ...) for the parameters
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/pages/page123')
        .with(query: { 'body-format' => 'storage' })
        .to_return(status: 200, body: '{"id": "page123", "title": "Page 1", "body": {"storage": {"value": "Content"}}, "version": {"number": 1}}', headers: { 'Content-Type' => 'application/json' })

      result = runner.get_page(settings: settings, page_id: 'page123')
      expect(result).to be_a(Hash)
      expect(result[:body]).to eq('Content')
    end
  end

  describe '#update_page' do
    it 'returns a hash with updated status' do
      stub_request(:put, 'https://example.atlassian.net/wiki/rest/api/v2/pages/page123')
        .to_return(status: 200, body: '{"id": "page123", "version": {"number": 2}}', headers: { 'Content-Type' => 'application/json' })

      result = runner.update_page(settings: settings, page_id: 'page123', title: 'Updated Title', content: '<p>Updated</p>')
      expect(result).to be_a(Hash)
      expect(result[:status]).to eq('updated')
    end
  end

  describe '#delete_page' do
    it 'returns a hash with deleted status' do
      stub_request(:delete, 'https://example.atlassian.net/wiki/rest/api/v2/pages/page123')
        .to_return(status: 204)

      result = runner.delete_page(settings: settings, page_id: 'page123')
      expect(result).to be_a(Hash)
      expect(result[:status]).to eq('deleted')
    end
  end
end
