# frozen_string_literal: true

require_relative '../../client'

module Legion
  module Extensions
    module Confluence
      module Pages
        module Runners
          module Pages
            def create_page(settings:, title:, space_id:, content:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              body = {
                spaceId: space_id,
                title: title,
                body: {
                  storage: {
                    value: content,
                    representation: 'storage'
                  }
                }
              }
              response = client.request(:post, '/rest/api/v2/pages', body: body)

              {
                id: response[:id],
                title: response[:title],
                status: 'created'
              }
            end

            def get_page(settings:, page_id:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              # Using v2 API to get page and its body
              response = client.request(:get, "/rest/api/v2/pages/#{page_id}?body-format=storage")

              {
                id: response[:id],
                title: response[:title],
                body: response.dig(:body, :storage, :value),
                version: response.dig(:version, :number)
              }
            end

            def update_page(settings:, page_id:, title:, content:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              body = {
                id: page_id,
                title: title,
                body: {
                  storage: {
                    value: content,
                    representation: 'storage'
                  }
                }
              }
              response = client.request(:put, "/rest/api/v2/pages/#{page_id}", body: body)

              {
                id: response[:id],
                version: response.dig(:version, :number),
                status: 'updated'
              }
            end

            def delete_page(settings:, page_id:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              client.request(:delete, "/rest/api/v2/pages/#{page_id}")

              {
                page_id: page_id,
                status: 'deleted'
              }
            end
          end
        end
      end
    end
  end
end
