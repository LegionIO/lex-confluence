# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../../lib/legion/extensions/confluence/helpers/client'

RSpec.describe Legion::Extensions::Confluence::Helpers::Client do
  let(:helpers) { Class.new { extend Legion::Extensions::Confluence::Helpers::Client } }

  describe '#confluence_resolve_page_id' do
    it 'returns the input if it is already a numeric ID' do
      expect(helpers.confluence_resolve_page_id('12345')).to eq('12345')
    end

    it 'returns the input if it is a UUID' do
      uuid = '550e8400-e29b-41d4-a716-446655440000'
      expect(helpers.confluence_resolve_page_id(uuid)).to eq(uuid)
    end

    it 'raises an error for invalid ID formats' do
      expect { helpers.confluence_resolve_page_id('invalid-id') }.to raise_error(ArgumentError)
    end
  end

  describe '#confluence_sanitize_content' do
    it 'strips XHTML tags and returns clean text' do
      xhtml = '<p>Hello <strong>World</strong>!</p>'
      expect(helpers.confluence_sanitize_content(xhtml)).to eq('Hello World!')
    end

    it 'handles empty content' do
      expect(helpers.confluence_sanitize_content('')).to eq('')
    end

    it 'handles nil content' do
      expect(helpers.confluence_sanitize_content(nil)).to eq('')
    end
  end
end
