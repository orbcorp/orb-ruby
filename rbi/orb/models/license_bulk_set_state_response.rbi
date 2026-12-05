# typed: strong

module Orb
  module Models
    class LicenseBulkSetStateResponse < Orb::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Orb::Models::LicenseBulkSetStateResponse,
            Orb::Internal::AnyHash
          )
        end

      # One result per operation, in request order.
      sig { returns(T::Array[Orb::Models::LicenseBulkSetStateResponse::Data]) }
      attr_accessor :data

      sig do
        params(
          data: T::Array[Orb::Models::LicenseBulkSetStateResponse::Data::OrHash]
        ).returns(T.attached_class)
      end
      def self.new(
        # One result per operation, in request order.
        data:
      )
      end

      sig do
        override.returns(
          { data: T::Array[Orb::Models::LicenseBulkSetStateResponse::Data] }
        )
      end
      def to_hash
      end

      class Data < Orb::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Orb::Models::LicenseBulkSetStateResponse::Data,
              Orb::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :external_license_id

        # Null when no license exists for this external id, or when the operation only
        # cancelled unstarted licenses.
        sig do
          returns(
            T.nilable(Orb::Models::LicenseBulkSetStateResponse::Data::License)
          )
        end
        attr_reader :license

        sig do
          params(
            license:
              T.nilable(
                Orb::Models::LicenseBulkSetStateResponse::Data::License::OrHash
              )
          ).void
        end
        attr_writer :license

        sig { returns(String) }
        attr_accessor :license_type_id

        sig do
          returns(
            Orb::Models::LicenseBulkSetStateResponse::Data::Result::TaggedSymbol
          )
        end
        attr_accessor :result

        sig do
          params(
            external_license_id: String,
            license:
              T.nilable(
                Orb::Models::LicenseBulkSetStateResponse::Data::License::OrHash
              ),
            license_type_id: String,
            result:
              Orb::Models::LicenseBulkSetStateResponse::Data::Result::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          external_license_id:,
          # Null when no license exists for this external id, or when the operation only
          # cancelled unstarted licenses.
          license:,
          license_type_id:,
          result:
        )
        end

        sig do
          override.returns(
            {
              external_license_id: String,
              license:
                T.nilable(
                  Orb::Models::LicenseBulkSetStateResponse::Data::License
                ),
              license_type_id: String,
              result:
                Orb::Models::LicenseBulkSetStateResponse::Data::Result::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        class License < Orb::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Orb::Models::LicenseBulkSetStateResponse::Data::License,
                Orb::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          sig { returns(T.nilable(Time)) }
          attr_accessor :end_date

          sig { returns(String) }
          attr_accessor :external_license_id

          sig { returns(String) }
          attr_accessor :license_type_id

          sig { returns(Time) }
          attr_accessor :start_date

          sig do
            returns(
              Orb::Models::LicenseBulkSetStateResponse::Data::License::Status::TaggedSymbol
            )
          end
          attr_accessor :status

          sig { returns(String) }
          attr_accessor :subscription_id

          # Null when no license exists for this external id, or when the operation only
          # cancelled unstarted licenses.
          sig do
            params(
              id: String,
              end_date: T.nilable(Time),
              external_license_id: String,
              license_type_id: String,
              start_date: Time,
              status:
                Orb::Models::LicenseBulkSetStateResponse::Data::License::Status::OrSymbol,
              subscription_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            id:,
            end_date:,
            external_license_id:,
            license_type_id:,
            start_date:,
            status:,
            subscription_id:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                end_date: T.nilable(Time),
                external_license_id: String,
                license_type_id: String,
                start_date: Time,
                status:
                  Orb::Models::LicenseBulkSetStateResponse::Data::License::Status::TaggedSymbol,
                subscription_id: String
              }
            )
          end
          def to_hash
          end

          module Status
            extend Orb::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Orb::Models::LicenseBulkSetStateResponse::Data::License::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ACTIVE =
              T.let(
                :active,
                Orb::Models::LicenseBulkSetStateResponse::Data::License::Status::TaggedSymbol
              )
            INACTIVE =
              T.let(
                :inactive,
                Orb::Models::LicenseBulkSetStateResponse::Data::License::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Orb::Models::LicenseBulkSetStateResponse::Data::License::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        module Result
          extend Orb::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Orb::Models::LicenseBulkSetStateResponse::Data::Result
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CREATED =
            T.let(
              :created,
              Orb::Models::LicenseBulkSetStateResponse::Data::Result::TaggedSymbol
            )
          REACTIVATED =
            T.let(
              :reactivated,
              Orb::Models::LicenseBulkSetStateResponse::Data::Result::TaggedSymbol
            )
          DEACTIVATED =
            T.let(
              :deactivated,
              Orb::Models::LicenseBulkSetStateResponse::Data::Result::TaggedSymbol
            )
          UNCHANGED =
            T.let(
              :unchanged,
              Orb::Models::LicenseBulkSetStateResponse::Data::Result::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Orb::Models::LicenseBulkSetStateResponse::Data::Result::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
