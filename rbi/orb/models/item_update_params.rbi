# typed: strong

module Orb
  module Models
    class ItemUpdateParams < Orb::Internal::Type::BaseModel
      extend Orb::Internal::Type::RequestParameters::Converter
      include Orb::Internal::Type::RequestParameters

      OrHash =
        T.type_alias { T.any(Orb::ItemUpdateParams, Orb::Internal::AnyHash) }

      sig { returns(String) }
      attr_accessor :item_id

      sig do
        returns(T.nilable(T::Array[Orb::ItemUpdateParams::ExternalConnection]))
      end
      attr_accessor :external_connections

      # User-specified key/value pairs for the resource. Individual keys can be removed
      # by setting the value to `null`, and the entire metadata mapping can be cleared
      # by setting `metadata` to `null`.
      sig { returns(T.nilable(T::Hash[Symbol, T.nilable(String)])) }
      attr_accessor :metadata

      sig { returns(T.nilable(String)) }
      attr_accessor :name

      sig do
        params(
          item_id: String,
          external_connections:
            T.nilable(
              T::Array[Orb::ItemUpdateParams::ExternalConnection::OrHash]
            ),
          metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
          name: T.nilable(String),
          request_options: Orb::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        item_id:,
        external_connections: nil,
        # User-specified key/value pairs for the resource. Individual keys can be removed
        # by setting the value to `null`, and the entire metadata mapping can be cleared
        # by setting `metadata` to `null`.
        metadata: nil,
        name: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            item_id: String,
            external_connections:
              T.nilable(T::Array[Orb::ItemUpdateParams::ExternalConnection]),
            metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
            name: T.nilable(String),
            request_options: Orb::RequestOptions
          }
        )
      end
      def to_hash
      end

      class ExternalConnection < Orb::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Orb::ItemUpdateParams::ExternalConnection,
              Orb::Internal::AnyHash
            )
          end

        # The name of the external system this item is connected to.
        sig do
          returns(
            Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::OrSymbol
          )
        end
        attr_accessor :external_connection_name

        # The identifier of this item in the external system.
        sig { returns(String) }
        attr_accessor :external_entity_id

        # Represents a connection between an Item and an external system for invoicing or
        # tax calculation purposes.
        sig do
          params(
            external_connection_name:
              Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::OrSymbol,
            external_entity_id: String
          ).returns(T.attached_class)
        end
        def self.new(
          # The name of the external system this item is connected to.
          external_connection_name:,
          # The identifier of this item in the external system.
          external_entity_id:
        )
        end

        sig do
          override.returns(
            {
              external_connection_name:
                Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::OrSymbol,
              external_entity_id: String
            }
          )
        end
        def to_hash
        end

        # The name of the external system this item is connected to.
        module ExternalConnectionName
          extend Orb::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          STRIPE =
            T.let(
              :stripe,
              Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::TaggedSymbol
            )
          QUICKBOOKS =
            T.let(
              :quickbooks,
              Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::TaggedSymbol
            )
          BILL_COM =
            T.let(
              :"bill.com",
              Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::TaggedSymbol
            )
          NETSUITE =
            T.let(
              :netsuite,
              Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::TaggedSymbol
            )
          TAXJAR =
            T.let(
              :taxjar,
              Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::TaggedSymbol
            )
          AVALARA =
            T.let(
              :avalara,
              Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::TaggedSymbol
            )
          ANROK =
            T.let(
              :anrok,
              Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::TaggedSymbol
            )
          NUMERAL =
            T.let(
              :numeral,
              Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::TaggedSymbol
            )
          STRIPE_TAX =
            T.let(
              :stripe_tax,
              Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::TaggedSymbol
            )
          TAXWIRE =
            T.let(
              :taxwire,
              Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Orb::ItemUpdateParams::ExternalConnection::ExternalConnectionName::TaggedSymbol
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
