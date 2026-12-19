# frozen_string_literal: true

module Orb
  module Models
    # @see Orb::Resources::Invoices#list
    class InvoiceListParams < Orb::Internal::Type::BaseModel
      extend Orb::Internal::Type::RequestParameters::Converter
      include Orb::Internal::Type::RequestParameters

      # @!attribute amount
      #
      #   @return [String, nil]
      optional :amount, String, nil?: true

      # @!attribute amount_gt
      #
      #   @return [String, nil]
      optional :amount_gt, String, nil?: true

      # @!attribute amount_lt
      #
      #   @return [String, nil]
      optional :amount_lt, String, nil?: true

      # @!attribute billing_entity_id
      #   Filters to objects issued by this billing entity. Filtering on the account's
      #   default billing entity also matches objects created before the account had
      #   billing entities.
      #
      #   @return [String, nil]
      optional :billing_entity_id, String, nil?: true

      # @!attribute cursor
      #   Cursor for pagination. This can be populated by the `next_cursor` value returned
      #   from the initial request.
      #
      #   @return [String, nil]
      optional :cursor, String, nil?: true

      # @!attribute customer_id
      #
      #   @return [String, nil]
      optional :customer_id, String, nil?: true

      # @!attribute date_type
      #
      #   @return [Symbol, Orb::Models::InvoiceListParams::DateType, nil]
      optional :date_type, enum: -> { Orb::InvoiceListParams::DateType }, nil?: true

      # @!attribute due_date
      #
      #   @return [Date, nil]
      optional :due_date, Date, nil?: true

      # @!attribute due_date_window
      #   Filters invoices by their due dates within a specific time range in the past.
      #   Specify the range as a number followed by 'd' (days) or 'm' (months). For
      #   example, '7d' filters invoices due in the last 7 days, and '2m' filters those
      #   due in the last 2 months.
      #
      #   @return [String, nil]
      optional :due_date_window, String, nil?: true

      # @!attribute due_date_gt
      #
      #   @return [Date, nil]
      optional :due_date_gt, Date, nil?: true

      # @!attribute due_date_lt
      #
      #   @return [Date, nil]
      optional :due_date_lt, Date, nil?: true

      # @!attribute external_customer_id
      #
      #   @return [String, nil]
      optional :external_customer_id, String, nil?: true

      # @!attribute include_zero_quantity_line_items
      #   Whether to return line items with a quantity of zero. When omitted, Orb follows
      #   the account's invoice setting for hiding zero-quantity line items, and returns
      #   every line item if that setting is off. A line item that is grouped as part of a
      #   line item minimum is always returned; an invoice-level minimum does not exempt
      #   it.
      #
      #   @return [Boolean, nil]
      optional :include_zero_quantity_line_items, Orb::Internal::Type::Boolean, nil?: true

      # @!attribute invoice_date_gt
      #
      #   @return [Time, nil]
      optional :invoice_date_gt, Time, nil?: true

      # @!attribute invoice_date_gte
      #
      #   @return [Time, nil]
      optional :invoice_date_gte, Time, nil?: true

      # @!attribute invoice_date_lt
      #
      #   @return [Time, nil]
      optional :invoice_date_lt, Time, nil?: true

      # @!attribute invoice_date_lte
      #
      #   @return [Time, nil]
      optional :invoice_date_lte, Time, nil?: true

      # @!attribute is_recurring
      #
      #   @return [Boolean, nil]
      optional :is_recurring, Orb::Internal::Type::Boolean, nil?: true

      # @!attribute limit
      #   The number of items to fetch. Defaults to 20.
      #
      #   @return [Integer, nil]
      optional :limit, Integer

      # @!attribute status
      #
      #   @return [Symbol, Orb::Models::InvoiceStatusFilter, Array<Symbol, Orb::Models::InvoiceStatusFilter>, nil]
      optional :status, union: -> { Orb::InvoiceListParams::Status }, nil?: true

      # @!attribute subscription_id
      #
      #   @return [String, nil]
      optional :subscription_id, String, nil?: true

      # @!method initialize(amount: nil, amount_gt: nil, amount_lt: nil, billing_entity_id: nil, cursor: nil, customer_id: nil, date_type: nil, due_date: nil, due_date_window: nil, due_date_gt: nil, due_date_lt: nil, external_customer_id: nil, include_zero_quantity_line_items: nil, invoice_date_gt: nil, invoice_date_gte: nil, invoice_date_lt: nil, invoice_date_lte: nil, is_recurring: nil, limit: nil, status: nil, subscription_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Orb::Models::InvoiceListParams} for more details.
      #
      #   @param amount [String, nil]
      #
      #   @param amount_gt [String, nil]
      #
      #   @param amount_lt [String, nil]
      #
      #   @param billing_entity_id [String, nil] Filters to objects issued by this billing entity. Filtering on the account's def
      #
      #   @param cursor [String, nil] Cursor for pagination. This can be populated by the `next_cursor` value returned
      #
      #   @param customer_id [String, nil]
      #
      #   @param date_type [Symbol, Orb::Models::InvoiceListParams::DateType, nil]
      #
      #   @param due_date [Date, nil]
      #
      #   @param due_date_window [String, nil] Filters invoices by their due dates within a specific time range in the past. Sp
      #
      #   @param due_date_gt [Date, nil]
      #
      #   @param due_date_lt [Date, nil]
      #
      #   @param external_customer_id [String, nil]
      #
      #   @param include_zero_quantity_line_items [Boolean, nil] Whether to return line items with a quantity of zero. When omitted, Orb follows
      #
      #   @param invoice_date_gt [Time, nil]
      #
      #   @param invoice_date_gte [Time, nil]
      #
      #   @param invoice_date_lt [Time, nil]
      #
      #   @param invoice_date_lte [Time, nil]
      #
      #   @param is_recurring [Boolean, nil]
      #
      #   @param limit [Integer] The number of items to fetch. Defaults to 20.
      #
      #   @param status [Symbol, Orb::Models::InvoiceStatusFilter, Array<Symbol, Orb::Models::InvoiceStatusFilter>, nil]
      #
      #   @param subscription_id [String, nil]
      #
      #   @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}]

      module DateType
        extend Orb::Internal::Type::Enum

        DUE_DATE = :due_date
        INVOICE_DATE = :invoice_date

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      module Status
        extend Orb::Internal::Type::Union

        variant enum: -> { Orb::InvoiceStatusFilter }

        variant -> { Orb::Models::InvoiceListParams::Status::InvoiceStatusFilterArray }

        # @!method self.variants
        #   @return [Array(Symbol, Orb::Models::InvoiceStatusFilter, Array<Symbol, Orb::Models::InvoiceStatusFilter>)]

        # @type [Orb::Internal::Type::Converter]
        InvoiceStatusFilterArray = Orb::Internal::Type::ArrayOf[enum: -> { Orb::InvoiceStatusFilter }]
      end
    end
  end
end
