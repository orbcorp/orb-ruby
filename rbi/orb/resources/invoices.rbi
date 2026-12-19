# typed: strong

module Orb
  module Resources
    # An [`Invoice`](/core-concepts#invoice) is a fundamental billing entity,
    # representing the request for payment for a single subscription. This includes a
    # set of line items, which correspond to prices in the subscription's plan and can
    # represent fixed recurring fees or usage-based fees. They are generated at the
    # end of a billing period, or as the result of an action, such as a cancellation.
    class Invoices
      # This endpoint is used to create a one-off invoice for a customer.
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
        ).returns(Orb::Invoice)
      end
      def create(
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

      # This endpoint allows you to update the `metadata`, `net_terms`, `due_date`,
      # `invoice_date`, and `auto_collection` properties on an invoice. If you pass null
      # for the metadata value, it will clear any existing metadata for that invoice.
      #
      # `metadata` can be modified regardless of invoice state. `net_terms`, `due_date`,
      # `invoice_date`, and `auto_collection` can only be modified if the invoice is in
      # a `draft` state. `invoice_date` can only be modified for non-subscription
      # invoices.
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
        ).returns(Orb::Invoice)
      end
      def update(
        invoice_id,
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

      # This endpoint returns a list of all [`Invoice`](/core-concepts#invoice)s for an
      # account in a list format.
      #
      # The list of invoices is ordered starting from the most recently issued invoice
      # date. The response also includes
      # [`pagination_metadata`](/api-reference/pagination), which lets the caller
      # retrieve the next page of results if they exist.
      #
      # By default, this only returns invoices that are `issued`, `paid`, or `synced`.
      #
      # When fetching any `draft` invoices, this returns the last-computed invoice
      # values for each draft invoice, which may not always be up-to-date since Orb
      # regularly refreshes invoices asynchronously.
      #
      # If you don't need line item details, minimums, maximums, or discounts, prefer
      # the [list invoices summary](/api-reference/invoice/list-invoices-summary)
      # endpoint for better performance.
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
        ).returns(Orb::Internal::Page[Orb::Invoice])
      end
      def list(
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

      # This endpoint deletes an invoice line item from a draft invoice.
      #
      # This endpoint only allows deletion of one-off line items (not subscription-based
      # line items). The invoice must be in a draft status for this operation to
      # succeed.
      sig do
        params(
          line_item_id: String,
          invoice_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).void
      end
      def delete_line_item(line_item_id, invoice_id:, request_options: {})
      end

      # This endpoint is used to fetch an [`Invoice`](/core-concepts#invoice) given an
      # identifier.
      sig do
        params(
          invoice_id: String,
          include_zero_quantity_line_items: T.nilable(T::Boolean),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Invoice)
      end
      def fetch(
        invoice_id,
        # Whether to return line items with a quantity of zero. When omitted, Orb follows
        # the account's invoice setting for hiding zero-quantity line items, and returns
        # every line item if that setting is off. A line item that is grouped as part of a
        # line item minimum is always returned; an invoice-level minimum does not exempt
        # it.
        include_zero_quantity_line_items: nil,
        request_options: {}
      )
      end

      # This endpoint can be used to fetch the upcoming
      # [invoice](/core-concepts#invoice) for the current billing period given a
      # subscription.
      sig do
        params(
          subscription_id: String,
          include_zero_quantity_line_items: T.nilable(T::Boolean),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Models::InvoiceFetchUpcomingResponse)
      end
      def fetch_upcoming(
        subscription_id:,
        # Whether to return line items with a quantity of zero. When omitted, Orb follows
        # the account's invoice setting for hiding zero-quantity line items, and returns
        # every line item if that setting is off. A line item that is grouped as part of a
        # line item minimum is always returned; an invoice-level minimum does not exempt
        # it.
        include_zero_quantity_line_items: nil,
        request_options: {}
      )
      end

      # This endpoint allows an eligible invoice to be issued manually. This is only
      # possible with invoices where status is `draft`, `will_auto_issue` is false, and
      # an `eligible_to_issue_at` is a time in the past. Issuing an invoice could
      # possibly trigger side effects, some of which could be customer-visible (e.g.
      # sending emails, auto-collecting payment, syncing the invoice to external
      # providers, etc).
      sig do
        params(
          invoice_id: String,
          synchronous: T::Boolean,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Invoice)
      end
      def issue(
        invoice_id,
        # If true, the invoice will be issued synchronously. If false, the invoice will be
        # issued asynchronously. The synchronous option is only available for invoices
        # that have no usage fees. If the invoice is configured to sync to an external
        # provider, a successful response from this endpoint guarantees the invoice is
        # present in the provider.
        synchronous: nil,
        request_options: {}
      )
      end

      # This endpoint allows an eligible invoice to be issued manually. This is only
      # possible with invoices where status is `draft`, `will_auto_issue` is false, and
      # an `eligible_to_issue_at` is a time in the past. Issuing an invoice could
      # possibly trigger side effects, some of which could be customer-visible (e.g.
      # sending emails, auto-collecting payment, syncing the invoice to external
      # providers, etc).
      #
      # This is a lighter-weight alternative to the issue invoice endpoint, returning an
      # invoice summary without any line item details.
      sig do
        params(
          invoice_id: String,
          synchronous: T::Boolean,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Models::InvoiceIssueSummaryResponse)
      end
      def issue_summary(
        invoice_id,
        # If true, the invoice will be issued synchronously. If false, the invoice will be
        # issued asynchronously. The synchronous option is only available for invoices
        # that have no usage fees. If the invoice is configured to sync to an external
        # provider, a successful response from this endpoint guarantees the invoice is
        # present in the provider.
        synchronous: nil,
        request_options: {}
      )
      end

      # This is a lighter-weight endpoint that returns a list of all
      # [`Invoice`](/core-concepts#invoice) summaries for an account in a list format.
      #
      # These invoice summaries do not include line item details, minimums, maximums,
      # and discounts, making this endpoint more efficient.
      #
      # The list of invoices is ordered starting from the most recently issued invoice
      # date. The response also includes
      # [`pagination_metadata`](/api-reference/pagination), which lets the caller
      # retrieve the next page of results if they exist.
      #
      # By default, this only returns invoices that are `issued`, `paid`, or `synced`.
      #
      # When fetching any `draft` invoices, this returns the last-computed invoice
      # values for each draft invoice, which may not always be up-to-date since Orb
      # regularly refreshes invoices asynchronously.
      sig do
        params(
          amount: T.nilable(String),
          amount_gt: T.nilable(String),
          amount_lt: T.nilable(String),
          billing_entity_id: T.nilable(String),
          cursor: T.nilable(String),
          customer_id: T.nilable(String),
          date_type:
            T.nilable(Orb::InvoiceListSummaryParams::DateType::OrSymbol),
          due_date: T.nilable(Date),
          due_date_window: T.nilable(String),
          due_date_gt: T.nilable(Date),
          due_date_lt: T.nilable(Date),
          external_customer_id: T.nilable(String),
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
        ).returns(Orb::Internal::Page[Orb::Models::InvoiceListSummaryResponse])
      end
      def list_summary(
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

      # This endpoint allows an invoice's status to be set to the `paid` status. This
      # can only be done to invoices that are in the `issued` or `synced` status.
      sig do
        params(
          invoice_id: String,
          payment_received_date: Date,
          external_id: T.nilable(String),
          notes: T.nilable(String),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Invoice)
      end
      def mark_paid(
        invoice_id,
        # A date string to specify the date of the payment.
        payment_received_date:,
        # An optional external ID to associate with the payment.
        external_id: nil,
        # An optional note to associate with the payment.
        notes: nil,
        request_options: {}
      )
      end

      # This endpoint collects payment for an invoice. By default, it uses the
      # customer's default payment method. Optionally, a shared payment token (SPT) can
      # be provided to pay using agent-granted credentials instead. This action can only
      # be taken on invoices with status "issued".
      #
      # A `200` response means Orb attempted the charge, not that the payment succeeded.
      # A declined card still returns `200`. To check the outcome, read the returned
      # invoice:
      #
      # - `status` is `paid` if the payment succeeded. It stays `issued` if the payment
      #   failed or is still processing.
      # - The newest entry in `payment_attempts` has `succeeded: true` only if the
      #   charge went through.
      #
      # Some payment methods (such as ACH debits) settle asynchronously, so the outcome
      # may not be known when this endpoint returns. Listen for the
      # `invoice.payment_succeeded` and `invoice.payment_failed` webhooks to get the
      # final result.
      sig do
        params(
          invoice_id: String,
          shared_payment_token_id: T.nilable(String),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Invoice)
      end
      def pay(
        invoice_id,
        # The ID of a shared payment token granted by an agent to use for this payment.
        shared_payment_token_id: nil,
        request_options: {}
      )
      end

      # This endpoint triggers a regeneration of the PDF for a finalized invoice.
      #
      # The invoice must be finalized (`issued`, `paid`, `synced`, or `void`) and must
      # already have an existing PDF. The original PDF is archived (not permanently
      # deleted) to maintain an audit trail.
      #
      # **Important Legal Considerations:**
      #
      # Regenerating invoice PDFs may not be permitted in all jurisdictions. Many tax
      # authorities require that issued invoices remain unmodified. Before using this
      # endpoint, ensure that:
      #
      # - Your local tax regulations permit modification of issued billing documents
      # - You have a legitimate business reason (e.g., fixing template errors, updating
      #   branding)
      # - You maintain proper records of the original PDF (archived automatically by
      #   Orb)
      #
      # Recommended use cases:
      #
      # - Correcting template rendering issues
      # - Applying updated company branding
      # - Updating customer data that was incorrect at issuance
      sig do
        params(
          invoice_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Invoice)
      end
      def regenerate_invoice_pdf(invoice_id, request_options: {})
      end

      # This endpoint triggers a regeneration of the receipt PDF for a paid invoice.
      #
      # The invoice must be in `paid` status and must already have an existing receipt
      # PDF. The original PDF is archived (not permanently deleted) to maintain an audit
      # trail.
      #
      # **Important Legal Considerations:**
      #
      # Regenerating receipt PDFs may not be permitted in all jurisdictions. Many tax
      # authorities require that issued receipts remain unmodified. Before using this
      # endpoint, ensure that:
      #
      # - Your local tax regulations permit modification of issued billing documents
      # - You have a legitimate business reason (e.g., fixing template errors, updating
      #   branding)
      # - You maintain proper records of the original PDF (archived automatically by
      #   Orb)
      #
      # Recommended use cases:
      #
      # - Correcting template rendering issues
      # - Applying updated company branding
      # - Updating customer data that was incorrect at issuance
      sig do
        params(
          invoice_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Invoice)
      end
      def regenerate_receipt_pdf(invoice_id, request_options: {})
      end

      # Resets the invoice's `hosted_invoice_url`. The existing URL stops working
      # immediately and the returned invoice has a new `hosted_invoice_url`.
      sig do
        params(
          invoice_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Invoice)
      end
      def reset_hosted_invoice_url(invoice_id, request_options: {})
      end

      # This endpoint allows an invoice's status to be set to the `void` status. This
      # can only be done to invoices that are in the `issued` status.
      #
      # If the associated invoice has used the customer balance to change the amount
      # due, the customer balance operation will be reverted. For example, if the
      # invoice used \$10 of customer balance, that amount will be added back to the
      # customer balance upon voiding.
      #
      # If the invoice was used to purchase a credit block, but the invoice is not yet
      # paid, the credit block will be voided. If the invoice was created due to a
      # top-up, the top-up will be disabled.
      sig do
        params(
          invoice_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Invoice)
      end
      def void(invoice_id, request_options: {})
      end

      # @api private
      sig { params(client: Orb::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
