# frozen_string_literal: true

require_relative '../../client'

module Legion
  module Extensions
    module Confluence
      module Comments
        module Runners
          module Comments
            def list_comments(settings:, page_id:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              response = client.request(:get, "/rest/api/v2/pages/#{page_id}/comments")

              {
                comments: response[:results] || [],
                total: response[:_links] ? 'available' : 'unavailable'
              }
            end

            def create_comment(settings:, page_id:, body:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              payload = {
                body: {
                  storage: {
                    value: body,
                    representation: 'storage'
                  }
                }
              }
              response = client.request(:post, "/rest/api/v2/pages/#{page_id}/comments", body: payload)

              {
                id: response[:id],
                status: 'created'
              }
            end
          end
        end
      end
    end
  end
end
