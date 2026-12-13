# typed: strong

module Orb
  module Models
    module Customers
      module Credits
        class TopUpListByExternalIDParams < Orb::Internal::Type::BaseModel
          extend Orb::Internal::Type::RequestParameters::Converter
          include Orb::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Orb::Customers::Credits::TopUpListByExternalIDParams,
                Orb::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :external_customer_id

          # Cursor for pagination. This can be populated by the `next_cursor` value returned
          # from the initial request.
          sig { returns(T.nilable(String)) }
          attr_accessor :cursor

          # If true, also return top-ups that were deactivated or replaced by a newer
          # top-up.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :include_inactive

          sig { params(include_inactive: T::Boolean).void }
          attr_writer :include_inactive

          # The number of items to fetch. Defaults to 20.
          sig { returns(T.nilable(Integer)) }
          attr_reader :limit

          sig { params(limit: Integer).void }
          attr_writer :limit

          sig do
            params(
              external_customer_id: String,
              cursor: T.nilable(String),
              include_inactive: T::Boolean,
              limit: Integer,
              request_options: Orb::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            external_customer_id:,
            # Cursor for pagination. This can be populated by the `next_cursor` value returned
            # from the initial request.
            cursor: nil,
            # If true, also return top-ups that were deactivated or replaced by a newer
            # top-up.
            include_inactive: nil,
            # The number of items to fetch. Defaults to 20.
            limit: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                external_customer_id: String,
                cursor: T.nilable(String),
                include_inactive: T::Boolean,
                limit: Integer,
                request_options: Orb::RequestOptions
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
