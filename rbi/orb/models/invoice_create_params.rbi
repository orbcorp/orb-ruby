# typed: strong

module Orb
  module Models
    class InvoiceCreateParams < Orb::Internal::Type::BaseModel
      extend Orb::Internal::Type::RequestParameters::Converter
      include Orb::Internal::Type::RequestParameters

      OrHash =
        T.type_alias { T.any(Orb::InvoiceCreateParams, Orb::Internal::AnyHash) }

      # An ISO 4217 currency string. Must be the same as the customer's currency if it
      # is set.
      sig { returns(String) }
      attr_accessor :currency

      # An ISO 8601 date or timestamp, interpreted in the customer's timezone. If a date
      # is set without a time, `invoice_date` is set to midnight on the chosen date in
      # the customer's timezone. `invoice_date` cannot be more than one year in the
      # future.
      sig { returns(Time) }
      attr_accessor :invoice_date

      sig { returns(T::Array[Orb::InvoiceCreateParams::LineItem]) }
      attr_accessor :line_items

      # Determines whether this invoice will automatically attempt to charge a saved
      # payment method, if any. If not specified, the invoice inherits the customer's
      # auto_collection setting.
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :auto_collection

      # The id of the active billing entity that issues this invoice. If not specified,
      # falls back to the customer's billing entity.
      sig { returns(T.nilable(String)) }
      attr_accessor :billing_entity_id

      # The id of the `Customer` to create this invoice for. One of `customer_id` and
      # `external_customer_id` are required.
      sig { returns(T.nilable(String)) }
      attr_accessor :customer_id

      # An optional discount to attach to the invoice.
      sig do
        returns(
          T.nilable(
            T.any(
              Orb::PercentageDiscount,
              Orb::TrialDiscount,
              Orb::UsageDiscount,
              Orb::AmountDiscount,
              Orb::Discount::TieredPercentage
            )
          )
        )
      end
      attr_accessor :discount

      # An optional custom due date for the invoice. If not set, the due date will be
      # calculated based on the `net_terms` value.
      sig { returns(T.nilable(Orb::InvoiceCreateParams::DueDate::Variants)) }
      attr_accessor :due_date

      # The external id of the active billing entity that issues this invoice.
      sig { returns(T.nilable(String)) }
      attr_accessor :external_billing_entity_id

      # The `external_customer_id` of the `Customer` to create this invoice for. One of
      # `customer_id` and `external_customer_id` are required.
      sig { returns(T.nilable(String)) }
      attr_accessor :external_customer_id

      # An optional memo to attach to the invoice. If no memo is provided, we will
      # attach the default memo
      sig { returns(T.nilable(String)) }
      attr_accessor :memo

      # User-specified key/value pairs for the resource. Individual keys can be removed
      # by setting the value to `null`, and the entire metadata mapping can be cleared
      # by setting `metadata` to `null`.
      sig { returns(T.nilable(T::Hash[Symbol, T.nilable(String)])) }
      attr_accessor :metadata

      # The number of days until the invoice is due, counting the start date as day 1,
      # so net 30 from October 1 is due October 30. The account's
      # [due date calculation method](/invoicing/payments#configuring-net-terms-and-collection-behavior)
      # sets whether the start date is the invoice date or the issuance date. A value of
      # '0' here represents that the invoice is due on issue. Do not set this field if
      # you want to set a custom due date.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :net_terms

      # The date tax is calculated as of, when it should differ from the invoice date.
      # Only for customers whose tax provider accepts a tax date.
      sig { returns(T.nilable(Date)) }
      attr_accessor :tax_date

      # When true, auto-issues the invoice on the invoice date. If the invoice date is
      # today's date or earlier, the invoice will be issued upon creation. When false,
      # the resulting invoice will require manual review to issue. Defaults to false.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :will_auto_issue

      sig { params(will_auto_issue: T::Boolean).void }
      attr_writer :will_auto_issue

      sig do
        params(
          currency: String,
          invoice_date: Time,
          line_items: T::Array[Orb::InvoiceCreateParams::LineItem::OrHash],
          auto_collection: T.nilable(T::Boolean),
          billing_entity_id: T.nilable(String),
          customer_id: T.nilable(String),
          discount:
            T.nilable(
              T.any(
                Orb::PercentageDiscount::OrHash,
                Orb::TrialDiscount::OrHash,
                Orb::UsageDiscount::OrHash,
                Orb::AmountDiscount::OrHash,
                Orb::Discount::TieredPercentage::OrHash
              )
            ),
          due_date: T.nilable(Orb::InvoiceCreateParams::DueDate::Variants),
          external_billing_entity_id: T.nilable(String),
          external_customer_id: T.nilable(String),
          memo: T.nilable(String),
          metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
          net_terms: T.nilable(Integer),
          tax_date: T.nilable(Date),
          will_auto_issue: T::Boolean,
          request_options: Orb::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # An ISO 4217 currency string. Must be the same as the customer's currency if it
        # is set.
        currency:,
        # An ISO 8601 date or timestamp, interpreted in the customer's timezone. If a date
        # is set without a time, `invoice_date` is set to midnight on the chosen date in
        # the customer's timezone. `invoice_date` cannot be more than one year in the
        # future.
        invoice_date:,
        line_items:,
        # Determines whether this invoice will automatically attempt to charge a saved
        # payment method, if any. If not specified, the invoice inherits the customer's
        # auto_collection setting.
        auto_collection: nil,
        # The id of the active billing entity that issues this invoice. If not specified,
        # falls back to the customer's billing entity.
        billing_entity_id: nil,
        # The id of the `Customer` to create this invoice for. One of `customer_id` and
        # `external_customer_id` are required.
        customer_id: nil,
        # An optional discount to attach to the invoice.
        discount: nil,
        # An optional custom due date for the invoice. If not set, the due date will be
        # calculated based on the `net_terms` value.
        due_date: nil,
        # The external id of the active billing entity that issues this invoice.
        external_billing_entity_id: nil,
        # The `external_customer_id` of the `Customer` to create this invoice for. One of
        # `customer_id` and `external_customer_id` are required.
        external_customer_id: nil,
        # An optional memo to attach to the invoice. If no memo is provided, we will
        # attach the default memo
        memo: nil,
        # User-specified key/value pairs for the resource. Individual keys can be removed
        # by setting the value to `null`, and the entire metadata mapping can be cleared
        # by setting `metadata` to `null`.
        metadata: nil,
        # The number of days until the invoice is due, counting the start date as day 1,
        # so net 30 from October 1 is due October 30. The account's
        # [due date calculation method](/invoicing/payments#configuring-net-terms-and-collection-behavior)
        # sets whether the start date is the invoice date or the issuance date. A value of
        # '0' here represents that the invoice is due on issue. Do not set this field if
        # you want to set a custom due date.
        net_terms: nil,
        # The date tax is calculated as of, when it should differ from the invoice date.
        # Only for customers whose tax provider accepts a tax date.
        tax_date: nil,
        # When true, auto-issues the invoice on the invoice date. If the invoice date is
        # today's date or earlier, the invoice will be issued upon creation. When false,
        # the resulting invoice will require manual review to issue. Defaults to false.
        will_auto_issue: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            currency: String,
            invoice_date: Time,
            line_items: T::Array[Orb::InvoiceCreateParams::LineItem],
            auto_collection: T.nilable(T::Boolean),
            billing_entity_id: T.nilable(String),
            customer_id: T.nilable(String),
            discount:
              T.nilable(
                T.any(
                  Orb::PercentageDiscount,
                  Orb::TrialDiscount,
                  Orb::UsageDiscount,
                  Orb::AmountDiscount,
                  Orb::Discount::TieredPercentage
                )
              ),
            due_date: T.nilable(Orb::InvoiceCreateParams::DueDate::Variants),
            external_billing_entity_id: T.nilable(String),
            external_customer_id: T.nilable(String),
            memo: T.nilable(String),
            metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
            net_terms: T.nilable(Integer),
            tax_date: T.nilable(Date),
            will_auto_issue: T::Boolean,
            request_options: Orb::RequestOptions
          }
        )
      end
      def to_hash
      end

      class LineItem < Orb::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Orb::InvoiceCreateParams::LineItem, Orb::Internal::AnyHash)
          end

        # A date string to specify the line item's end date in the customer's timezone.
        sig { returns(Date) }
        attr_accessor :end_date

        sig { returns(String) }
        attr_accessor :item_id

        sig { returns(Orb::InvoiceCreateParams::LineItem::ModelType::OrSymbol) }
        attr_accessor :model_type

        # The name of the line item.
        sig { returns(String) }
        attr_accessor :name

        # The number of units on the line item
        sig { returns(Float) }
        attr_accessor :quantity

        # A date string to specify the line item's start date in the customer's timezone.
        sig { returns(Date) }
        attr_accessor :start_date

        # Configuration for unit pricing
        sig { returns(Orb::UnitConfig) }
        attr_reader :unit_config

        sig { params(unit_config: Orb::UnitConfig::OrHash).void }
        attr_writer :unit_config

        sig do
          params(
            end_date: Date,
            item_id: String,
            model_type: Orb::InvoiceCreateParams::LineItem::ModelType::OrSymbol,
            name: String,
            quantity: Float,
            start_date: Date,
            unit_config: Orb::UnitConfig::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # A date string to specify the line item's end date in the customer's timezone.
          end_date:,
          item_id:,
          model_type:,
          # The name of the line item.
          name:,
          # The number of units on the line item
          quantity:,
          # A date string to specify the line item's start date in the customer's timezone.
          start_date:,
          # Configuration for unit pricing
          unit_config:
        )
        end

        sig do
          override.returns(
            {
              end_date: Date,
              item_id: String,
              model_type:
                Orb::InvoiceCreateParams::LineItem::ModelType::OrSymbol,
              name: String,
              quantity: Float,
              start_date: Date,
              unit_config: Orb::UnitConfig
            }
          )
        end
        def to_hash
        end

        module ModelType
          extend Orb::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Orb::InvoiceCreateParams::LineItem::ModelType)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          UNIT =
            T.let(
              :unit,
              Orb::InvoiceCreateParams::LineItem::ModelType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Orb::InvoiceCreateParams::LineItem::ModelType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      # An optional custom due date for the invoice. If not set, the due date will be
      # calculated based on the `net_terms` value.
      module DueDate
        extend Orb::Internal::Type::Union

        Variants = T.type_alias { T.any(Date, Time) }

        sig do
          override.returns(
            T::Array[Orb::InvoiceCreateParams::DueDate::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end
