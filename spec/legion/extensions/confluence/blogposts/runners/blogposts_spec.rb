# frozen_string_literal: true

require 'spec_helper'
require 'webmock/rspec'
require 'legion/extensions/confluence/blogposts/runners/blogposts'

RSpec.describe Legion::Extensions::Confluence::Blogposts::Runners::Blogposts do
  let(:settings) { { confluence_base_url: 'https://example.atlassian.net/wiki', confluence_api_token: 'token' } }
  let(:runner) { Class.new { extend Legion::Extensions::Confluence::Blogposts::Runners::Blogposts } }

  describe '#list_blogposts' do
    it 'returns a hash with blogposts' do
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/blogposts')
        .to_return(status: 200, body: '{"results": [{"id": "bp123", "title": "Blog Post 1"}], "_links": {}}', headers: { 'Content-Type' => 'application/json' })

      result = runner.list_blogposts(settings: settings)
      expect(result).to be_a(Hash)
      expect(result[:blogposts]).to eq([{ id: 'bp123', title: 'Blog Post 1' }])
    end
  end

  describe '#get_blogpost' do
    it 'returns a hash with blogpost content' do
      # Use .with(query: ...) for the parameters
      stub_request(:get, 'https://example.atlassian.net/wiki/rest/api/v2/blogposts/bp123')
        .with(query: { 'body-format' => 'storage' })
        .to_return(status: 200, body: '{"id": "bp123", "title": "Blog Post 1", "body": {"storage": {"value": "Blog Content"}}}', headers: { 'Content-Type' => 'application/json' })

      result = runner.get_blogpost(settings: settings, id: 'bp123')
      expect(result).to be_a(Hash)
      expect(result[:body]).to eq('Blog Content')
    end
  end
end
