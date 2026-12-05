# typed: strong

module Orb
  module Models
    class LicenseBulkSetStateParams < Orb::Internal::Type::BaseModel
      extend Orb::Internal::Type::RequestParameters::Converter
      include Orb::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Orb::LicenseBulkSetStateParams, Orb::Internal::AnyHash)
        end

      # The licenses to set active or inactive, 100 at most by default. A license can
      # appear only once.
      sig { returns(T::Array[Orb::LicenseBulkSetStateParams::Operation]) }
      attr_accessor :operations

      sig { returns(String) }
      attr_accessor :subscription_id

      sig do
        params(
          operations:
            T::Array[Orb::LicenseBulkSetStateParams::Operation::OrHash],
          subscription_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The licenses to set active or inactive, 100 at most by default. A license can
        # appear only once.
        operations:,
        subscription_id:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            operations: T::Array[Orb::LicenseBulkSetStateParams::Operation],
            subscription_id: String,
            request_options: Orb::RequestOptions
          }
        )
      end
      def to_hash
      end

      class Operation < Orb::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Orb::LicenseBulkSetStateParams::Operation,
              Orb::Internal::AnyHash
            )
          end

        # The state the license should end up in.
        sig { returns(T::Boolean) }
        attr_accessor :active

        # The external identifier for the license.
        sig { returns(String) }
        attr_accessor :external_license_id

        sig { returns(String) }
        attr_accessor :license_type_id

        # When the change takes effect, at the start of this date in the customer's
        # timezone. Defaults to today for an activation and tomorrow for a deactivation. A
        # deactivation date of today or earlier means tomorrow.
        sig { returns(T.nilable(Date)) }
        attr_accessor :date

        sig do
          params(
            active: T::Boolean,
            external_license_id: String,
            license_type_id: String,
            date: T.nilable(Date)
          ).returns(T.attached_class)
        end
        def self.new(
          # The state the license should end up in.
          active:,
          # The external identifier for the license.
          external_license_id:,
          license_type_id:,
          # When the change takes effect, at the start of this date in the customer's
          # timezone. Defaults to today for an activation and tomorrow for a deactivation. A
          # deactivation date of today or earlier means tomorrow.
          date: nil
        )
        end

        sig do
          override.returns(
            {
              active: T::Boolean,
              external_license_id: String,
              license_type_id: String,
              date: T.nilable(Date)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
