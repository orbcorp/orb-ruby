# frozen_string_literal: true

module Orb
  module Resources
    class Webhooks
      class Standard
        # @api private
        #
        # @param client [Orb::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end
