# frozen_string_literal: true

module Orb
  module Models
    module Customers
      module Credits
        class ExpirationChangeLedgerEntry < Orb::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute actor
          #   The dashboard user or API key that performed the ledger operation, discriminated
          #   by `type`. Null when Orb performed it, such as a scheduled credit allocation,
          #   usage deduction, expiration, top-up, or commitment true-up.
          #
          #   @return [Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryUserActor, Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryAPIKeyActor, nil]
          required :actor,
                   union: -> {
                     Orb::Customers::Credits::ExpirationChangeLedgerEntry::Actor
                   },
                   nil?: true

          # @!attribute amount
          #
          #   @return [Float]
          required :amount, Float

          # @!attribute created_at
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute credit_block
          #
          #   @return [Orb::Models::Customers::Credits::AffectedBlock]
          required :credit_block, -> { Orb::Customers::Credits::AffectedBlock }

          # @!attribute currency
          #
          #   @return [String]
          required :currency, String

          # @!attribute customer
          #
          #   @return [Orb::Models::CustomerMinified]
          required :customer, -> { Orb::CustomerMinified }

          # @!attribute description
          #
          #   @return [String, nil]
          required :description, String, nil?: true

          # @!attribute ending_balance
          #
          #   @return [Float]
          required :ending_balance, Float

          # @!attribute entry_status
          #
          #   @return [Symbol, Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::EntryStatus]
          required :entry_status, enum: -> { Orb::Customers::Credits::ExpirationChangeLedgerEntry::EntryStatus }

          # @!attribute entry_type
          #
          #   @return [Symbol, Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::EntryType]
          required :entry_type, enum: -> { Orb::Customers::Credits::ExpirationChangeLedgerEntry::EntryType }

          # @!attribute ledger_sequence_number
          #
          #   @return [Integer]
          required :ledger_sequence_number, Integer

          # @!attribute metadata
          #   User specified key-value pairs for the resource. If not present, this defaults
          #   to an empty dictionary. Individual keys can be removed by setting the value to
          #   `null`, and the entire metadata mapping can be cleared by setting `metadata` to
          #   `null`.
          #
          #   @return [Hash{Symbol=>String}]
          required :metadata, Orb::Internal::Type::HashOf[String]

          # @!attribute new_block_expiry_date
          #
          #   @return [Time, nil]
          required :new_block_expiry_date, Time, nil?: true

          # @!attribute starting_balance
          #
          #   @return [Float]
          required :starting_balance, Float

          # @!method initialize(id:, actor:, amount:, created_at:, credit_block:, currency:, customer:, description:, ending_balance:, entry_status:, entry_type:, ledger_sequence_number:, metadata:, new_block_expiry_date:, starting_balance:)
          #   Some parameter documentations has been truncated, see
          #   {Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry} for more details.
          #
          #   @param id [String]
          #
          #   @param actor [Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryUserActor, Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryAPIKeyActor, nil] The dashboard user or API key that performed the ledger operation, discriminated
          #
          #   @param amount [Float]
          #
          #   @param created_at [Time]
          #
          #   @param credit_block [Orb::Models::Customers::Credits::AffectedBlock]
          #
          #   @param currency [String]
          #
          #   @param customer [Orb::Models::CustomerMinified]
          #
          #   @param description [String, nil]
          #
          #   @param ending_balance [Float]
          #
          #   @param entry_status [Symbol, Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::EntryStatus]
          #
          #   @param entry_type [Symbol, Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::EntryType]
          #
          #   @param ledger_sequence_number [Integer]
          #
          #   @param metadata [Hash{Symbol=>String}] User specified key-value pairs for the resource. If not present, this defaults t
          #
          #   @param new_block_expiry_date [Time, nil]
          #
          #   @param starting_balance [Float]

          # The dashboard user or API key that performed the ledger operation, discriminated
          # by `type`. Null when Orb performed it, such as a scheduled credit allocation,
          # usage deduction, expiration, top-up, or commitment true-up.
          #
          # @see Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry#actor
          module Actor
            extend Orb::Internal::Type::Union

            variant -> { Orb::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryUserActor }

            variant -> { Orb::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryAPIKeyActor }

            class LedgerEntryUserActor < Orb::Internal::Type::BaseModel
              # @!attribute id
              #   The ID of the dashboard user.
              #
              #   @return [String]
              required :id, String

              # @!attribute email
              #   The user's email address. Null when the action was taken by Orb support or no
              #   email is on record.
              #
              #   @return [String, nil]
              required :email, String, nil?: true

              # @!attribute name
              #   The user's name, or `Orb Support` when the action was taken by Orb support.
              #
              #   @return [String, nil]
              required :name, String, nil?: true

              # @!attribute type
              #
              #   @return [Symbol, Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryUserActor::Type]
              required :type,
                       enum: -> { Orb::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryUserActor::Type }

              # @!method initialize(id:, email:, name:, type:)
              #   Some parameter documentations has been truncated, see
              #   {Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryUserActor}
              #   for more details.
              #
              #   @param id [String] The ID of the dashboard user.
              #
              #   @param email [String, nil] The user's email address. Null when the action was taken by Orb support or no em
              #
              #   @param name [String, nil] The user's name, or `Orb Support` when the action was taken by Orb support.
              #
              #   @param type [Symbol, Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryUserActor::Type]

              # @see Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryUserActor#type
              module Type
                extend Orb::Internal::Type::Enum

                USER = :user

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            class LedgerEntryAPIKeyActor < Orb::Internal::Type::BaseModel
              # @!attribute id
              #   The ID of the API key.
              #
              #   @return [String]
              required :id, String

              # @!attribute name
              #   The name given to the API key. Unchanged if the key has since been revoked.
              #
              #   @return [String, nil]
              required :name, String, nil?: true

              # @!attribute type
              #
              #   @return [Symbol, Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryAPIKeyActor::Type]
              required :type,
                       enum: -> { Orb::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryAPIKeyActor::Type }

              # @!method initialize(id:, name:, type:)
              #   @param id [String] The ID of the API key.
              #
              #   @param name [String, nil] The name given to the API key. Unchanged if the key has since been revoked.
              #
              #   @param type [Symbol, Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryAPIKeyActor::Type]

              # @see Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryAPIKeyActor#type
              module Type
                extend Orb::Internal::Type::Enum

                API_KEY = :api_key

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @!method self.variants
            #   @return [Array(Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryUserActor, Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry::Actor::LedgerEntryAPIKeyActor)]
          end

          # @see Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry#entry_status
          module EntryStatus
            extend Orb::Internal::Type::Enum

            COMMITTED = :committed
            PENDING = :pending

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Orb::Models::Customers::Credits::ExpirationChangeLedgerEntry#entry_type
          module EntryType
            extend Orb::Internal::Type::Enum

            EXPIRATION_CHANGE = :expiration_change

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
