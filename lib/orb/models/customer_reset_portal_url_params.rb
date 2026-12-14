# frozen_string_literal: true

module Orb
  module Models
    # @see Orb::Resources::Customers#reset_portal_url
    class CustomerResetPortalURLParams < Orb::Internal::Type::BaseModel
      extend Orb::Internal::Type::RequestParameters::Converter
      include Orb::Internal::Type::RequestParameters

      # @!attribute customer_id
      #
      #   @return [String]
      required :customer_id, String

      # @!method initialize(customer_id:, request_options: {})
      #   @param customer_id [String]
      #   @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
