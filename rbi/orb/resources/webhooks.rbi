# typed: strong

module Orb
  module Resources
    class Webhooks
      sig { returns(Orb::Resources::Webhooks::Standard) }
      attr_reader :standard

      # @api private
      sig { params(client: Orb::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
