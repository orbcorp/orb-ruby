# frozen_string_literal: true

module Orb
  module Resources
    class Webhooks
      # @return [Orb::Resources::Webhooks::Standard]
      attr_reader :standard

      # @api private
      #
      # @param client [Orb::Client]
      def initialize(client:)
        @client = client
        @standard = Orb::Resources::Webhooks::Standard.new(client: client)
      end
    end
  end
end
