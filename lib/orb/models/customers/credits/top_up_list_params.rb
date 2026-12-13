# frozen_string_literal: true

module Orb
  module Models
    module Customers
      module Credits
        # @see Orb::Resources::Customers::Credits::TopUps#list
        class TopUpListParams < Orb::Internal::Type::BaseModel
          extend Orb::Internal::Type::RequestParameters::Converter
          include Orb::Internal::Type::RequestParameters

          # @!attribute customer_id
          #
          #   @return [String]
          required :customer_id, String

          # @!attribute cursor
          #   Cursor for pagination. This can be populated by the `next_cursor` value returned
          #   from the initial request.
          #
          #   @return [String, nil]
          optional :cursor, String, nil?: true

          # @!attribute include_inactive
          #   If true, also return top-ups that were deactivated or replaced by a newer
          #   top-up.
          #
          #   @return [Boolean, nil]
          optional :include_inactive, Orb::Internal::Type::Boolean

          # @!attribute limit
          #   The number of items to fetch. Defaults to 20.
          #
          #   @return [Integer, nil]
          optional :limit, Integer

          # @!method initialize(customer_id:, cursor: nil, include_inactive: nil, limit: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Orb::Models::Customers::Credits::TopUpListParams} for more details.
          #
          #   @param customer_id [String]
          #
          #   @param cursor [String, nil] Cursor for pagination. This can be populated by the `next_cursor` value returned
          #
          #   @param include_inactive [Boolean] If true, also return top-ups that were deactivated or replaced by a newer top-up
          #
          #   @param limit [Integer] The number of items to fetch. Defaults to 20.
          #
          #   @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
