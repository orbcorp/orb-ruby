# frozen_string_literal: true

module Orb
  module Models
    # @see Orb::Resources::Licenses#bulk_set_state
    class LicenseBulkSetStateResponse < Orb::Internal::Type::BaseModel
      # @!attribute data
      #   One result per operation, in request order.
      #
      #   @return [Array<Orb::Models::LicenseBulkSetStateResponse::Data>]
      required :data, -> { Orb::Internal::Type::ArrayOf[Orb::Models::LicenseBulkSetStateResponse::Data] }

      # @!method initialize(data:)
      #   @param data [Array<Orb::Models::LicenseBulkSetStateResponse::Data>] One result per operation, in request order.

      class Data < Orb::Internal::Type::BaseModel
        # @!attribute external_license_id
        #
        #   @return [String]
        required :external_license_id, String

        # @!attribute license
        #   Null when no license exists for this external id, or when the operation only
        #   cancelled unstarted licenses.
        #
        #   @return [Orb::Models::LicenseBulkSetStateResponse::Data::License, nil]
        required :license, -> { Orb::Models::LicenseBulkSetStateResponse::Data::License }, nil?: true

        # @!attribute license_type_id
        #
        #   @return [String]
        required :license_type_id, String

        # @!attribute result
        #
        #   @return [Symbol, Orb::Models::LicenseBulkSetStateResponse::Data::Result]
        required :result, enum: -> { Orb::Models::LicenseBulkSetStateResponse::Data::Result }

        # @!method initialize(external_license_id:, license:, license_type_id:, result:)
        #   Some parameter documentations has been truncated, see
        #   {Orb::Models::LicenseBulkSetStateResponse::Data} for more details.
        #
        #   @param external_license_id [String]
        #
        #   @param license [Orb::Models::LicenseBulkSetStateResponse::Data::License, nil] Null when no license exists for this external id, or when the operation only can
        #
        #   @param license_type_id [String]
        #
        #   @param result [Symbol, Orb::Models::LicenseBulkSetStateResponse::Data::Result]

        # @see Orb::Models::LicenseBulkSetStateResponse::Data#license
        class License < Orb::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute end_date
          #
          #   @return [Time, nil]
          required :end_date, Time, nil?: true

          # @!attribute external_license_id
          #
          #   @return [String]
          required :external_license_id, String

          # @!attribute license_type_id
          #
          #   @return [String]
          required :license_type_id, String

          # @!attribute start_date
          #
          #   @return [Time]
          required :start_date, Time

          # @!attribute status
          #
          #   @return [Symbol, Orb::Models::LicenseBulkSetStateResponse::Data::License::Status]
          required :status, enum: -> { Orb::Models::LicenseBulkSetStateResponse::Data::License::Status }

          # @!attribute subscription_id
          #
          #   @return [String]
          required :subscription_id, String

          # @!method initialize(id:, end_date:, external_license_id:, license_type_id:, start_date:, status:, subscription_id:)
          #   Null when no license exists for this external id, or when the operation only
          #   cancelled unstarted licenses.
          #
          #   @param id [String]
          #   @param end_date [Time, nil]
          #   @param external_license_id [String]
          #   @param license_type_id [String]
          #   @param start_date [Time]
          #   @param status [Symbol, Orb::Models::LicenseBulkSetStateResponse::Data::License::Status]
          #   @param subscription_id [String]

          # @see Orb::Models::LicenseBulkSetStateResponse::Data::License#status
          module Status
            extend Orb::Internal::Type::Enum

            ACTIVE = :active
            INACTIVE = :inactive

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Orb::Models::LicenseBulkSetStateResponse::Data#result
        module Result
          extend Orb::Internal::Type::Enum

          CREATED = :created
          REACTIVATED = :reactivated
          DEACTIVATED = :deactivated
          UNCHANGED = :unchanged

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
