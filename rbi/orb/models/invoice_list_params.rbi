# typed: strong

module Orb
  module Models
    class InvoiceListParams < Orb::Internal::Type::BaseModel
      extend Orb::Internal::Type::RequestParameters::Converter
      include Orb::Internal::Type::RequestParameters

      OrHash =
        T.type_alias { T.any(Orb::InvoiceListParams, Orb::Internal::AnyHash) }

      sig { returns(T.nilable(String)) }
      attr_accessor :amount

      sig { returns(T.nilable(String)) }
      attr_accessor :amount_gt

      sig { returns(T.nilable(String)) }
      attr_accessor :amount_lt

      # Filters to objects issued by this billing entity. Filtering on the account's
      # default billing entity also matches objects created before the account had
      # billing entities.
      sig { returns(T.nilable(String)) }
      attr_accessor :billing_entity_id

      # Cursor for pagination. This can be populated by the `next_cursor` value returned
      # from the initial request.
      sig { returns(T.nilable(String)) }
      attr_accessor :cursor

      sig { returns(T.nilable(String)) }
      attr_accessor :customer_id

      sig { returns(T.nilable(Orb::InvoiceListParams::DateType::OrSymbol)) }
      attr_accessor :date_type

      sig { returns(T.nilable(Date)) }
      attr_accessor :due_date

      # Filters invoices by their due dates within a specific time range in the past.
      # Specify the range as a number followed by 'd' (days) or 'm' (months). For
      # example, '7d' filters invoices due in the last 7 days, and '2m' filters those
      # due in the last 2 months.
      sig { returns(T.nilable(String)) }
      attr_accessor :due_date_window

      sig { returns(T.nilable(Date)) }
      attr_accessor :due_date_gt

      sig { returns(T.nilable(Date)) }
      attr_accessor :due_date_lt

      sig { returns(T.nilable(String)) }
      attr_accessor :external_customer_id

      # Whether to return line items with a quantity of zero. When omitted, Orb follows
      # the account's invoice setting for hiding zero-quantity line items, and returns
      # every line item if that setting is off. A line item that is grouped as part of a
      # line item minimum is always returned; an invoice-level minimum does not exempt
      # it.
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :include_zero_quantity_line_items

      sig { returns(T.nilable(Time)) }
      attr_accessor :invoice_date_gt

      sig { returns(T.nilable(Time)) }
      attr_accessor :invoice_date_gte

      sig { returns(T.nilable(Time)) }
      attr_accessor :invoice_date_lt

      sig { returns(T.nilable(Time)) }
      attr_accessor :invoice_date_lte

      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :is_recurring

      # The number of items to fetch. Defaults to 20.
      sig { returns(T.nilable(Integer)) }
      attr_reader :limit

      sig { params(limit: Integer).void }
      attr_writer :limit

      sig do
        returns(
          T.nilable(
            T.any(
              Orb::InvoiceStatusFilter::OrSymbol,
              T::Array[Orb::InvoiceStatusFilter::OrSymbol]
            )
          )
        )
      end
      attr_accessor :status

      sig { returns(T.nilable(String)) }
      attr_accessor :subscription_id

      sig do
        params(
          amount: T.nilable(String),
          amount_gt: T.nilable(String),
          amount_lt: T.nilable(String),
          billing_entity_id: T.nilable(String),
          cursor: T.nilable(String),
          customer_id: T.nilable(String),
          date_type: T.nilable(Orb::InvoiceListParams::DateType::OrSymbol),
          due_date: T.nilable(Date),
          due_date_window: T.nilable(String),
          due_date_gt: T.nilable(Date),
          due_date_lt: T.nilable(Date),
          external_customer_id: T.nilable(String),
          include_zero_quantity_line_items: T.nilable(T::Boolean),
          invoice_date_gt: T.nilable(Time),
          invoice_date_gte: T.nilable(Time),
          invoice_date_lt: T.nilable(Time),
          invoice_date_lte: T.nilable(Time),
          is_recurring: T.nilable(T::Boolean),
          limit: Integer,
          status:
            T.nilable(
              T.any(
                Orb::InvoiceStatusFilter::OrSymbol,
                T::Array[Orb::InvoiceStatusFilter::OrSymbol]
              )
            ),
          subscription_id: T.nilable(String),
          request_options: Orb::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        amount: nil,
        amount_gt: nil,
        amount_lt: nil,
        # Filters to objects issued by this billing entity. Filtering on the account's
        # default billing entity also matches objects created before the account had
        # billing entities.
        billing_entity_id: nil,
        # Cursor for pagination. This can be populated by the `next_cursor` value returned
        # from the initial request.
        cursor: nil,
        customer_id: nil,
        date_type: nil,
        due_date: nil,
        # Filters invoices by their due dates within a specific time range in the past.
        # Specify the range as a number followed by 'd' (days) or 'm' (months). For
        # example, '7d' filters invoices due in the last 7 days, and '2m' filters those
        # due in the last 2 months.
        due_date_window: nil,
        due_date_gt: nil,
        due_date_lt: nil,
        external_customer_id: nil,
        # Whether to return line items with a quantity of zero. When omitted, Orb follows
        # the account's invoice setting for hiding zero-quantity line items, and returns
        # every line item if that setting is off. A line item that is grouped as part of a
        # line item minimum is always returned; an invoice-level minimum does not exempt
        # it.
        include_zero_quantity_line_items: nil,
        invoice_date_gt: nil,
        invoice_date_gte: nil,
        invoice_date_lt: nil,
        invoice_date_lte: nil,
        is_recurring: nil,
        # The number of items to fetch. Defaults to 20.
        limit: nil,
        status: nil,
        subscription_id: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            amount: T.nilable(String),
            amount_gt: T.nilable(String),
            amount_lt: T.nilable(String),
            billing_entity_id: T.nilable(String),
            cursor: T.nilable(String),
            customer_id: T.nilable(String),
            date_type: T.nilable(Orb::InvoiceListParams::DateType::OrSymbol),
            due_date: T.nilable(Date),
            due_date_window: T.nilable(String),
            due_date_gt: T.nilable(Date),
            due_date_lt: T.nilable(Date),
            external_customer_id: T.nilable(String),
            include_zero_quantity_line_items: T.nilable(T::Boolean),
            invoice_date_gt: T.nilable(Time),
            invoice_date_gte: T.nilable(Time),
            invoice_date_lt: T.nilable(Time),
            invoice_date_lte: T.nilable(Time),
            is_recurring: T.nilable(T::Boolean),
            limit: Integer,
            status:
              T.nilable(
                T.any(
                  Orb::InvoiceStatusFilter::OrSymbol,
                  T::Array[Orb::InvoiceStatusFilter::OrSymbol]
                )
              ),
            subscription_id: T.nilable(String),
            request_options: Orb::RequestOptions
          }
        )
      end
      def to_hash
      end

      module DateType
        extend Orb::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Orb::InvoiceListParams::DateType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DUE_DATE =
          T.let(:due_date, Orb::InvoiceListParams::DateType::TaggedSymbol)
        INVOICE_DATE =
          T.let(:invoice_date, Orb::InvoiceListParams::DateType::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Orb::InvoiceListParams::DateType::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      module Status
        extend Orb::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Orb::InvoiceStatusFilter::TaggedSymbol,
              T::Array[Orb::InvoiceStatusFilter::TaggedSymbol]
            )
          end

        sig do
          override.returns(T::Array[Orb::InvoiceListParams::Status::Variants])
        end
        def self.variants
        end

        InvoiceStatusFilterArray =
          T.let(
            Orb::Internal::Type::ArrayOf[enum: Orb::InvoiceStatusFilter],
            Orb::Internal::Type::Converter
          )
      end
    end
  end
end
