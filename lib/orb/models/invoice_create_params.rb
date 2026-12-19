# frozen_string_literal: true

module Orb
  module Models
    # @see Orb::Resources::Invoices#create
    class InvoiceCreateParams < Orb::Internal::Type::BaseModel
      extend Orb::Internal::Type::RequestParameters::Converter
      include Orb::Internal::Type::RequestParameters

      # @!attribute currency
      #   An ISO 4217 currency string. Must be the same as the customer's currency if it
      #   is set.
      #
      #   @return [String]
      required :currency, String

      # @!attribute invoice_date
      #   An ISO 8601 date or timestamp, interpreted in the customer's timezone. If a date
      #   is set without a time, `invoice_date` is set to midnight on the chosen date in
      #   the customer's timezone. `invoice_date` cannot be more than one year in the
      #   future.
      #
      #   @return [Time]
      required :invoice_date, Time

      # @!attribute line_items
      #
      #   @return [Array<Orb::Models::InvoiceCreateParams::LineItem>]
      required :line_items, -> { Orb::Internal::Type::ArrayOf[Orb::InvoiceCreateParams::LineItem] }

      # @!attribute auto_collection
      #   Determines whether this invoice will automatically attempt to charge a saved
      #   payment method, if any. If not specified, the invoice inherits the customer's
      #   auto_collection setting.
      #
      #   @return [Boolean, nil]
      optional :auto_collection, Orb::Internal::Type::Boolean, nil?: true

      # @!attribute billing_entity_id
      #   The id of the active billing entity that issues this invoice. If not specified,
      #   falls back to the customer's billing entity.
      #
      #   @return [String, nil]
      optional :billing_entity_id, String, nil?: true

      # @!attribute customer_id
      #   The id of the `Customer` to create this invoice for. One of `customer_id` and
      #   `external_customer_id` are required.
      #
      #   @return [String, nil]
      optional :customer_id, String, nil?: true

      # @!attribute discount
      #   An optional discount to attach to the invoice.
      #
      #   @return [Orb::Models::PercentageDiscount, Orb::Models::TrialDiscount, Orb::Models::UsageDiscount, Orb::Models::AmountDiscount, Orb::Models::Discount::TieredPercentage, nil]
      optional :discount, union: -> { Orb::Discount }, nil?: true

      # @!attribute due_date
      #   An optional custom due date for the invoice. If not set, the due date will be
      #   calculated based on the `net_terms` value.
      #
      #   @return [Date, Time, nil]
      optional :due_date, union: -> { Orb::InvoiceCreateParams::DueDate }, nil?: true

      # @!attribute external_billing_entity_id
      #   The external id of the active billing entity that issues this invoice.
      #
      #   @return [String, nil]
      optional :external_billing_entity_id, String, nil?: true

      # @!attribute external_customer_id
      #   The `external_customer_id` of the `Customer` to create this invoice for. One of
      #   `customer_id` and `external_customer_id` are required.
      #
      #   @return [String, nil]
      optional :external_customer_id, String, nil?: true

      # @!attribute memo
      #   An optional memo to attach to the invoice. If no memo is provided, we will
      #   attach the default memo
      #
      #   @return [String, nil]
      optional :memo, String, nil?: true

      # @!attribute metadata
      #   User-specified key/value pairs for the resource. Individual keys can be removed
      #   by setting the value to `null`, and the entire metadata mapping can be cleared
      #   by setting `metadata` to `null`.
      #
      #   @return [Hash{Symbol=>String, nil}, nil]
      optional :metadata, Orb::Internal::Type::HashOf[String, nil?: true], nil?: true

      # @!attribute net_terms
      #   The number of days until the invoice is due, counting the start date as day 1,
      #   so net 30 from October 1 is due October 30. The account's
      #   [due date calculation method](/invoicing/payments#configuring-net-terms-and-collection-behavior)
      #   sets whether the start date is the invoice date or the issuance date. A value of
      #   '0' here represents that the invoice is due on issue. Do not set this field if
      #   you want to set a custom due date.
      #
      #   @return [Integer, nil]
      optional :net_terms, Integer, nil?: true

      # @!attribute tax_date
      #   The date tax is calculated as of, when it should differ from the invoice date.
      #   Only for customers whose tax provider accepts a tax date.
      #
      #   @return [Date, nil]
      optional :tax_date, Date, nil?: true

      # @!attribute will_auto_issue
      #   When true, auto-issues the invoice on the invoice date. If the invoice date is
      #   today's date or earlier, the invoice will be issued upon creation. When false,
      #   the resulting invoice will require manual review to issue. Defaults to false.
      #
      #   @return [Boolean, nil]
      optional :will_auto_issue, Orb::Internal::Type::Boolean

      # @!method initialize(currency:, invoice_date:, line_items:, auto_collection: nil, billing_entity_id: nil, customer_id: nil, discount: nil, due_date: nil, external_billing_entity_id: nil, external_customer_id: nil, memo: nil, metadata: nil, net_terms: nil, tax_date: nil, will_auto_issue: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Orb::Models::InvoiceCreateParams} for more details.
      #
      #   @param currency [String] An ISO 4217 currency string. Must be the same as the customer's currency if it i
      #
      #   @param invoice_date [Time] An ISO 8601 date or timestamp, interpreted in the customer's timezone. If a date
      #
      #   @param line_items [Array<Orb::Models::InvoiceCreateParams::LineItem>]
      #
      #   @param auto_collection [Boolean, nil] Determines whether this invoice will automatically attempt to charge a saved pay
      #
      #   @param billing_entity_id [String, nil] The id of the active billing entity that issues this invoice. If not specified,
      #
      #   @param customer_id [String, nil] The id of the `Customer` to create this invoice for. One of `customer_id` and `e
      #
      #   @param discount [Orb::Models::PercentageDiscount, Orb::Models::TrialDiscount, Orb::Models::UsageDiscount, Orb::Models::AmountDiscount, Orb::Models::Discount::TieredPercentage, nil] An optional discount to attach to the invoice.
      #
      #   @param due_date [Date, Time, nil] An optional custom due date for the invoice. If not set, the due date will be ca
      #
      #   @param external_billing_entity_id [String, nil] The external id of the active billing entity that issues this invoice.
      #
      #   @param external_customer_id [String, nil] The `external_customer_id` of the `Customer` to create this invoice for. One of
      #
      #   @param memo [String, nil] An optional memo to attach to the invoice. If no memo is provided, we will attac
      #
      #   @param metadata [Hash{Symbol=>String, nil}, nil] User-specified key/value pairs for the resource. Individual keys can be removed
      #
      #   @param net_terms [Integer, nil] The number of days until the invoice is due, counting the start date as day 1, s
      #
      #   @param tax_date [Date, nil] The date tax is calculated as of, when it should differ from the invoice date. O
      #
      #   @param will_auto_issue [Boolean] When true, auto-issues the invoice on the invoice date. If the invoice date is t
      #
      #   @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}]

      class LineItem < Orb::Internal::Type::BaseModel
        # @!attribute end_date
        #   A date string to specify the line item's end date in the customer's timezone.
        #
        #   @return [Date]
        required :end_date, Date

        # @!attribute item_id
        #
        #   @return [String]
        required :item_id, String

        # @!attribute model_type
        #
        #   @return [Symbol, Orb::Models::InvoiceCreateParams::LineItem::ModelType]
        required :model_type, enum: -> { Orb::InvoiceCreateParams::LineItem::ModelType }

        # @!attribute name
        #   The name of the line item.
        #
        #   @return [String]
        required :name, String

        # @!attribute quantity
        #   The number of units on the line item
        #
        #   @return [Float]
        required :quantity, Float

        # @!attribute start_date
        #   A date string to specify the line item's start date in the customer's timezone.
        #
        #   @return [Date]
        required :start_date, Date

        # @!attribute unit_config
        #   Configuration for unit pricing
        #
        #   @return [Orb::Models::UnitConfig]
        required :unit_config, -> { Orb::UnitConfig }

        # @!method initialize(end_date:, item_id:, model_type:, name:, quantity:, start_date:, unit_config:)
        #   @param end_date [Date] A date string to specify the line item's end date in the customer's timezone.
        #
        #   @param item_id [String]
        #
        #   @param model_type [Symbol, Orb::Models::InvoiceCreateParams::LineItem::ModelType]
        #
        #   @param name [String] The name of the line item.
        #
        #   @param quantity [Float] The number of units on the line item
        #
        #   @param start_date [Date] A date string to specify the line item's start date in the customer's timezone.
        #
        #   @param unit_config [Orb::Models::UnitConfig] Configuration for unit pricing

        # @see Orb::Models::InvoiceCreateParams::LineItem#model_type
        module ModelType
          extend Orb::Internal::Type::Enum

          UNIT = :unit

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # An optional custom due date for the invoice. If not set, the due date will be
      # calculated based on the `net_terms` value.
      module DueDate
        extend Orb::Internal::Type::Union

        variant Date

        variant Time

        # @!method self.variants
        #   @return [Array(Date, Time)]
      end
    end
  end
end
