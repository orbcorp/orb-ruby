# typed: strong

module Orb
  module Models
    class InvoiceUpdateParams < Orb::Internal::Type::BaseModel
      extend Orb::Internal::Type::RequestParameters::Converter
      include Orb::Internal::Type::RequestParameters

      OrHash =
        T.type_alias { T.any(Orb::InvoiceUpdateParams, Orb::Internal::AnyHash) }

      sig { returns(String) }
      attr_accessor :invoice_id

      # Determines whether this invoice will automatically attempt to charge a saved
      # payment method, if any. Can only be modified on draft invoices. If not
      # specified, the invoice's existing setting is unchanged.
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :auto_collection

      # An optional custom due date for the invoice. If not set, the due date will be
      # calculated based on the `net_terms` value.
      sig { returns(T.nilable(Orb::InvoiceUpdateParams::DueDate::Variants)) }
      attr_accessor :due_date

      # The date of the invoice. Can only be modified for one-off draft invoices.
      sig do
        returns(T.nilable(Orb::InvoiceUpdateParams::InvoiceDate::Variants))
      end
      attr_accessor :invoice_date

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
      # `null` clears it. Can only be modified on draft invoices whose tax provider
      # accepts a tax date.
      sig { returns(T.nilable(Date)) }
      attr_accessor :tax_date

      sig do
        params(
          invoice_id: String,
          auto_collection: T.nilable(T::Boolean),
          due_date: T.nilable(Orb::InvoiceUpdateParams::DueDate::Variants),
          invoice_date:
            T.nilable(Orb::InvoiceUpdateParams::InvoiceDate::Variants),
          metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
          net_terms: T.nilable(Integer),
          tax_date: T.nilable(Date),
          request_options: Orb::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        invoice_id:,
        # Determines whether this invoice will automatically attempt to charge a saved
        # payment method, if any. Can only be modified on draft invoices. If not
        # specified, the invoice's existing setting is unchanged.
        auto_collection: nil,
        # An optional custom due date for the invoice. If not set, the due date will be
        # calculated based on the `net_terms` value.
        due_date: nil,
        # The date of the invoice. Can only be modified for one-off draft invoices.
        invoice_date: nil,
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
        # `null` clears it. Can only be modified on draft invoices whose tax provider
        # accepts a tax date.
        tax_date: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            invoice_id: String,
            auto_collection: T.nilable(T::Boolean),
            due_date: T.nilable(Orb::InvoiceUpdateParams::DueDate::Variants),
            invoice_date:
              T.nilable(Orb::InvoiceUpdateParams::InvoiceDate::Variants),
            metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
            net_terms: T.nilable(Integer),
            tax_date: T.nilable(Date),
            request_options: Orb::RequestOptions
          }
        )
      end
      def to_hash
      end

      # An optional custom due date for the invoice. If not set, the due date will be
      # calculated based on the `net_terms` value.
      module DueDate
        extend Orb::Internal::Type::Union

        Variants = T.type_alias { T.any(Date, Time) }

        sig do
          override.returns(
            T::Array[Orb::InvoiceUpdateParams::DueDate::Variants]
          )
        end
        def self.variants
        end
      end

      # The date of the invoice. Can only be modified for one-off draft invoices.
      module InvoiceDate
        extend Orb::Internal::Type::Union

        Variants = T.type_alias { T.any(Date, Time) }

        sig do
          override.returns(
            T::Array[Orb::InvoiceUpdateParams::InvoiceDate::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end
