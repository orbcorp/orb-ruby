# frozen_string_literal: true

module Orb
  module Models
    # @see Orb::Resources::Licenses#bulk_set_state
    class LicenseBulkSetStateParams < Orb::Internal::Type::BaseModel
      extend Orb::Internal::Type::RequestParameters::Converter
      include Orb::Internal::Type::RequestParameters

      # @!attribute operations
      #   The licenses to set active or inactive, 100 at most by default. A license can
      #   appear only once.
      #
      #   @return [Array<Orb::Models::LicenseBulkSetStateParams::Operation>]
      required :operations, -> { Orb::Internal::Type::ArrayOf[Orb::LicenseBulkSetStateParams::Operation] }

      # @!attribute subscription_id
      #
      #   @return [String]
      required :subscription_id, String

      # @!method initialize(operations:, subscription_id:, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Orb::Models::LicenseBulkSetStateParams} for more details.
      #
      #   @param operations [Array<Orb::Models::LicenseBulkSetStateParams::Operation>] The licenses to set active or inactive, 100 at most by default. A license can ap
      #
      #   @param subscription_id [String]
      #
      #   @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}]

      class Operation < Orb::Internal::Type::BaseModel
        # @!attribute active
        #   The state the license should end up in.
        #
        #   @return [Boolean]
        required :active, Orb::Internal::Type::Boolean

        # @!attribute external_license_id
        #   The external identifier for the license.
        #
        #   @return [String]
        required :external_license_id, String

        # @!attribute license_type_id
        #
        #   @return [String]
        required :license_type_id, String

        # @!attribute date
        #   When the change takes effect, at the start of this date in the customer's
        #   timezone. Defaults to today for an activation and tomorrow for a deactivation. A
        #   deactivation date of today or earlier means tomorrow.
        #
        #   @return [Date, nil]
        optional :date, Date, nil?: true

        # @!method initialize(active:, external_license_id:, license_type_id:, date: nil)
        #   Some parameter documentations has been truncated, see
        #   {Orb::Models::LicenseBulkSetStateParams::Operation} for more details.
        #
        #   @param active [Boolean] The state the license should end up in.
        #
        #   @param external_license_id [String] The external identifier for the license.
        #
        #   @param license_type_id [String]
        #
        #   @param date [Date, nil] When the change takes effect, at the start of this date in the customer's timezo
      end
    end
  end
end
