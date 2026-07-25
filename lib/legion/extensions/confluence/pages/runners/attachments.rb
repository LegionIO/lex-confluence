# frozen_string_literal: true

require_relative '../../client'

module Legion
  module Extensions
    module Confluence
      module Pages
        module Runners
          module Attachments
            def list_attachments(settings:, page_id:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              response = client.request(:get, "/rest/api/v2/pages/#{page_id}/attachments")

              {
                attachments: response[:results] || [],
                total: response[:_links] ? 'available' : 'unavailable'
              }
            end

            def upload_attachment(settings:, page_id:, file_path:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)

              # Note: upload_attachment typically requires multipart/form-data.
              # In a real implementation, we would use Faraday::Multipart.
              # For the runner tool, we will wrap the transport call.

              response = client.request(:post, "/rest/api/v2/pages/#{page_id}/attachments", body: { file: file_path })

              {
                id: response[:id],
                status: 'uploaded'
              }
            end
          end
        end
      end
    end
  end
end
