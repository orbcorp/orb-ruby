# frozen_string_literal: true

module Orb
  module Resources
    # An [`Invoice`](/core-concepts#invoice) is a fundamental billing entity,
    # representing the request for payment for a single subscription. This includes a
    # set of line items, which correspond to prices in the subscription's plan and can
    # represent fixed recurring fees or usage-based fees. They are generated at the
    # end of a billing period, or as the result of an action, such as a cancellation.
    class Invoices
      # Some parameter documentations has been truncated, see
      # {Orb::Models::InvoiceCreateParams} for more details.
      #
      # This endpoint is used to create a one-off invoice for a customer.
      #
      # @overload create(currency:, invoice_date:, line_items:, auto_collection: nil, billing_entity_id: nil, customer_id: nil, discount: nil, due_date: nil, external_billing_entity_id: nil, external_customer_id: nil, memo: nil, metadata: nil, net_terms: nil, tax_date: nil, will_auto_issue: nil, request_options: {})
      #
      # @param currency [String] An ISO 4217 currency string. Must be the same as the customer's currency if it i
      #
      # @param invoice_date [Time] An ISO 8601 date or timestamp, interpreted in the customer's timezone. If a date
      #
      # @param line_items [Array<Orb::Models::InvoiceCreateParams::LineItem>]
      #
      # @param auto_collection [Boolean, nil] Determines whether this invoice will automatically attempt to charge a saved pay
      #
      # @param billing_entity_id [String, nil] The id of the active billing entity that issues this invoice. If not specified,
      #
      # @param customer_id [String, nil] The id of the `Customer` to create this invoice for. One of `customer_id` and `e
      #
      # @param discount [Orb::Models::PercentageDiscount, Orb::Models::TrialDiscount, Orb::Models::UsageDiscount, Orb::Models::AmountDiscount, Orb::Models::Discount::TieredPercentage, nil] An optional discount to attach to the invoice.
      #
      # @param due_date [Date, Time, nil] An optional custom due date for the invoice. If not set, the due date will be ca
      #
      # @param external_billing_entity_id [String, nil] The external id of the active billing entity that issues this invoice.
      #
      # @param external_customer_id [String, nil] The `external_customer_id` of the `Customer` to create this invoice for. One of
      #
      # @param memo [String, nil] An optional memo to attach to the invoice. If no memo is provided, we will attac
      #
      # @param metadata [Hash{Symbol=>String, nil}, nil] User-specified key/value pairs for the resource. Individual keys can be removed
      #
      # @param net_terms [Integer, nil] The number of days until the invoice is due, counting the start date as day 1, s
      #
      # @param tax_date [Date, nil] The date tax is calculated as of, when it should differ from the invoice date. O
      #
      # @param will_auto_issue [Boolean] When true, auto-issues the invoice on the invoice date. If the invoice date is t
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Invoice]
      #
      # @see Orb::Models::InvoiceCreateParams
      def create(params)
        parsed, options = Orb::InvoiceCreateParams.dump_request(params)
        @client.request(method: :post, path: "invoices", body: parsed, model: Orb::Invoice, options: options)
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::InvoiceUpdateParams} for more details.
      #
      # This endpoint allows you to update the `metadata`, `net_terms`, `due_date`,
      # `invoice_date`, and `auto_collection` properties on an invoice. If you pass null
      # for the metadata value, it will clear any existing metadata for that invoice.
      #
      # `metadata` can be modified regardless of invoice state. `net_terms`, `due_date`,
      # `invoice_date`, and `auto_collection` can only be modified if the invoice is in
      # a `draft` state. `invoice_date` can only be modified for non-subscription
      # invoices.
      #
      # @overload update(invoice_id, auto_collection: nil, due_date: nil, invoice_date: nil, metadata: nil, net_terms: nil, tax_date: nil, request_options: {})
      #
      # @param invoice_id [String]
      #
      # @param auto_collection [Boolean, nil] Determines whether this invoice will automatically attempt to charge a saved pay
      #
      # @param due_date [Date, Time, nil] An optional custom due date for the invoice. If not set, the due date will be ca
      #
      # @param invoice_date [Date, Time, nil] The date of the invoice. Can only be modified for one-off draft invoices.
      #
      # @param metadata [Hash{Symbol=>String, nil}, nil] User-specified key/value pairs for the resource. Individual keys can be removed
      #
      # @param net_terms [Integer, nil] The number of days until the invoice is due, counting the start date as day 1, s
      #
      # @param tax_date [Date, nil] The date tax is calculated as of, when it should differ from the invoice date. `
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Invoice]
      #
      # @see Orb::Models::InvoiceUpdateParams
      def update(invoice_id, params = {})
        parsed, options = Orb::InvoiceUpdateParams.dump_request(params)
        @client.request(
          method: :put,
          path: ["invoices/%1$s", invoice_id],
          body: parsed,
          model: Orb::Invoice,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::InvoiceListParams} for more details.
      #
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
      #
      # @overload list(amount: nil, amount_gt: nil, amount_lt: nil, billing_entity_id: nil, cursor: nil, customer_id: nil, date_type: nil, due_date: nil, due_date_window: nil, due_date_gt: nil, due_date_lt: nil, external_customer_id: nil, include_zero_quantity_line_items: nil, invoice_date_gt: nil, invoice_date_gte: nil, invoice_date_lt: nil, invoice_date_lte: nil, is_recurring: nil, limit: nil, status: nil, subscription_id: nil, request_options: {})
      #
      # @param amount [String, nil]
      #
      # @param amount_gt [String, nil]
      #
      # @param amount_lt [String, nil]
      #
      # @param billing_entity_id [String, nil] Filters to objects issued by this billing entity. Filtering on the account's def
      #
      # @param cursor [String, nil] Cursor for pagination. This can be populated by the `next_cursor` value returned
      #
      # @param customer_id [String, nil]
      #
      # @param date_type [Symbol, Orb::Models::InvoiceListParams::DateType, nil]
      #
      # @param due_date [Date, nil]
      #
      # @param due_date_window [String, nil] Filters invoices by their due dates within a specific time range in the past. Sp
      #
      # @param due_date_gt [Date, nil]
      #
      # @param due_date_lt [Date, nil]
      #
      # @param external_customer_id [String, nil]
      #
      # @param include_zero_quantity_line_items [Boolean, nil] Whether to return line items with a quantity of zero. When omitted, Orb follows
      #
      # @param invoice_date_gt [Time, nil]
      #
      # @param invoice_date_gte [Time, nil]
      #
      # @param invoice_date_lt [Time, nil]
      #
      # @param invoice_date_lte [Time, nil]
      #
      # @param is_recurring [Boolean, nil]
      #
      # @param limit [Integer] The number of items to fetch. Defaults to 20.
      #
      # @param status [Symbol, Orb::Models::InvoiceStatusFilter, Array<Symbol, Orb::Models::InvoiceStatusFilter>, nil]
      #
      # @param subscription_id [String, nil]
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Internal::Page<Orb::Models::Invoice>]
      #
      # @see Orb::Models::InvoiceListParams
      def list(params = {})
        parsed, options = Orb::InvoiceListParams.dump_request(params)
        query = Orb::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "invoices",
          query: query.transform_keys(
            amount_gt: "amount[gt]",
            amount_lt: "amount[lt]",
            due_date_gt: "due_date[gt]",
            due_date_lt: "due_date[lt]",
            invoice_date_gt: "invoice_date[gt]",
            invoice_date_gte: "invoice_date[gte]",
            invoice_date_lt: "invoice_date[lt]",
            invoice_date_lte: "invoice_date[lte]"
          ),
          page: Orb::Internal::Page,
          model: Orb::Invoice,
          options: options
        )
      end

      # This endpoint deletes an invoice line item from a draft invoice.
      #
      # This endpoint only allows deletion of one-off line items (not subscription-based
      # line items). The invoice must be in a draft status for this operation to
      # succeed.
      #
      # @overload delete_line_item(line_item_id, invoice_id:, request_options: {})
      #
      # @param line_item_id [String]
      # @param invoice_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Orb::Models::InvoiceDeleteLineItemParams
      def delete_line_item(line_item_id, params)
        parsed, options = Orb::InvoiceDeleteLineItemParams.dump_request(params)
        invoice_id =
          parsed.delete(:invoice_id) do
            raise ArgumentError.new("missing required path argument #{_1}")
          end
        @client.request(
          method: :delete,
          path: ["invoices/%1$s/invoice_line_items/%2$s", invoice_id, line_item_id],
          model: NilClass,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::InvoiceFetchParams} for more details.
      #
      # This endpoint is used to fetch an [`Invoice`](/core-concepts#invoice) given an
      # identifier.
      #
      # @overload fetch(invoice_id, include_zero_quantity_line_items: nil, request_options: {})
      #
      # @param invoice_id [String]
      #
      # @param include_zero_quantity_line_items [Boolean, nil] Whether to return line items with a quantity of zero. When omitted, Orb follows
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Invoice]
      #
      # @see Orb::Models::InvoiceFetchParams
      def fetch(invoice_id, params = {})
        parsed, options = Orb::InvoiceFetchParams.dump_request(params)
        query = Orb::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["invoices/%1$s", invoice_id],
          query: query,
          model: Orb::Invoice,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::InvoiceFetchUpcomingParams} for more details.
      #
      # This endpoint can be used to fetch the upcoming
      # [invoice](/core-concepts#invoice) for the current billing period given a
      # subscription.
      #
      # @overload fetch_upcoming(subscription_id:, include_zero_quantity_line_items: nil, request_options: {})
      #
      # @param subscription_id [String]
      #
      # @param include_zero_quantity_line_items [Boolean, nil] Whether to return line items with a quantity of zero. When omitted, Orb follows
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::InvoiceFetchUpcomingResponse]
      #
      # @see Orb::Models::InvoiceFetchUpcomingParams
      def fetch_upcoming(params)
        parsed, options = Orb::InvoiceFetchUpcomingParams.dump_request(params)
        query = Orb::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "invoices/upcoming",
          query: query,
          model: Orb::Models::InvoiceFetchUpcomingResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::InvoiceIssueParams} for more details.
      #
      # This endpoint allows an eligible invoice to be issued manually. This is only
      # possible with invoices where status is `draft`, `will_auto_issue` is false, and
      # an `eligible_to_issue_at` is a time in the past. Issuing an invoice could
      # possibly trigger side effects, some of which could be customer-visible (e.g.
      # sending emails, auto-collecting payment, syncing the invoice to external
      # providers, etc).
      #
      # @overload issue(invoice_id, synchronous: nil, request_options: {})
      #
      # @param invoice_id [String]
      #
      # @param synchronous [Boolean] If true, the invoice will be issued synchronously. If false, the invoice will be
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Invoice]
      #
      # @see Orb::Models::InvoiceIssueParams
      def issue(invoice_id, params = {})
        parsed, options = Orb::InvoiceIssueParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["invoices/%1$s/issue", invoice_id],
          body: parsed,
          model: Orb::Invoice,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::InvoiceIssueSummaryParams} for more details.
      #
      # This endpoint allows an eligible invoice to be issued manually. This is only
      # possible with invoices where status is `draft`, `will_auto_issue` is false, and
      # an `eligible_to_issue_at` is a time in the past. Issuing an invoice could
      # possibly trigger side effects, some of which could be customer-visible (e.g.
      # sending emails, auto-collecting payment, syncing the invoice to external
      # providers, etc).
      #
      # This is a lighter-weight alternative to the issue invoice endpoint, returning an
      # invoice summary without any line item details.
      #
      # @overload issue_summary(invoice_id, synchronous: nil, request_options: {})
      #
      # @param invoice_id [String]
      #
      # @param synchronous [Boolean] If true, the invoice will be issued synchronously. If false, the invoice will be
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::InvoiceIssueSummaryResponse]
      #
      # @see Orb::Models::InvoiceIssueSummaryParams
      def issue_summary(invoice_id, params = {})
        parsed, options = Orb::InvoiceIssueSummaryParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["invoices/summary/%1$s/issue", invoice_id],
          body: parsed,
          model: Orb::Models::InvoiceIssueSummaryResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::InvoiceListSummaryParams} for more details.
      #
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
      #
      # @overload list_summary(amount: nil, amount_gt: nil, amount_lt: nil, billing_entity_id: nil, cursor: nil, customer_id: nil, date_type: nil, due_date: nil, due_date_window: nil, due_date_gt: nil, due_date_lt: nil, external_customer_id: nil, invoice_date_gt: nil, invoice_date_gte: nil, invoice_date_lt: nil, invoice_date_lte: nil, is_recurring: nil, limit: nil, status: nil, subscription_id: nil, request_options: {})
      #
      # @param amount [String, nil]
      #
      # @param amount_gt [String, nil]
      #
      # @param amount_lt [String, nil]
      #
      # @param billing_entity_id [String, nil] Filters to objects issued by this billing entity. Filtering on the account's def
      #
      # @param cursor [String, nil] Cursor for pagination. This can be populated by the `next_cursor` value returned
      #
      # @param customer_id [String, nil]
      #
      # @param date_type [Symbol, Orb::Models::InvoiceListSummaryParams::DateType, nil]
      #
      # @param due_date [Date, nil]
      #
      # @param due_date_window [String, nil] Filters invoices by their due dates within a specific time range in the past. Sp
      #
      # @param due_date_gt [Date, nil]
      #
      # @param due_date_lt [Date, nil]
      #
      # @param external_customer_id [String, nil]
      #
      # @param invoice_date_gt [Time, nil]
      #
      # @param invoice_date_gte [Time, nil]
      #
      # @param invoice_date_lt [Time, nil]
      #
      # @param invoice_date_lte [Time, nil]
      #
      # @param is_recurring [Boolean, nil]
      #
      # @param limit [Integer] The number of items to fetch. Defaults to 20.
      #
      # @param status [Symbol, Orb::Models::InvoiceStatusFilter, Array<Symbol, Orb::Models::InvoiceStatusFilter>, nil]
      #
      # @param subscription_id [String, nil]
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Internal::Page<Orb::Models::InvoiceListSummaryResponse>]
      #
      # @see Orb::Models::InvoiceListSummaryParams
      def list_summary(params = {})
        parsed, options = Orb::InvoiceListSummaryParams.dump_request(params)
        query = Orb::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "invoices/summary",
          query: query.transform_keys(
            amount_gt: "amount[gt]",
            amount_lt: "amount[lt]",
            due_date_gt: "due_date[gt]",
            due_date_lt: "due_date[lt]",
            invoice_date_gt: "invoice_date[gt]",
            invoice_date_gte: "invoice_date[gte]",
            invoice_date_lt: "invoice_date[lt]",
            invoice_date_lte: "invoice_date[lte]"
          ),
          page: Orb::Internal::Page,
          model: Orb::Models::InvoiceListSummaryResponse,
          options: options
        )
      end

      # This endpoint allows an invoice's status to be set to the `paid` status. This
      # can only be done to invoices that are in the `issued` or `synced` status.
      #
      # @overload mark_paid(invoice_id, payment_received_date:, external_id: nil, notes: nil, request_options: {})
      #
      # @param invoice_id [String]
      #
      # @param payment_received_date [Date] A date string to specify the date of the payment.
      #
      # @param external_id [String, nil] An optional external ID to associate with the payment.
      #
      # @param notes [String, nil] An optional note to associate with the payment.
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Invoice]
      #
      # @see Orb::Models::InvoiceMarkPaidParams
      def mark_paid(invoice_id, params)
        parsed, options = Orb::InvoiceMarkPaidParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["invoices/%1$s/mark_paid", invoice_id],
          body: parsed,
          model: Orb::Invoice,
          options: options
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
      #
      # @overload pay(invoice_id, shared_payment_token_id: nil, request_options: {})
      #
      # @param invoice_id [String]
      #
      # @param shared_payment_token_id [String, nil] The ID of a shared payment token granted by an agent to use for this payment.
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Invoice]
      #
      # @see Orb::Models::InvoicePayParams
      def pay(invoice_id, params = {})
        parsed, options = Orb::InvoicePayParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["invoices/%1$s/pay", invoice_id],
          body: parsed,
          model: Orb::Invoice,
          options: options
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
      #
      # @overload regenerate_invoice_pdf(invoice_id, request_options: {})
      #
      # @param invoice_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Invoice]
      #
      # @see Orb::Models::InvoiceRegenerateInvoicePdfParams
      def regenerate_invoice_pdf(invoice_id, params = {})
        @client.request(
          method: :post,
          path: ["invoices/%1$s/regenerate_invoice_pdf", invoice_id],
          model: Orb::Invoice,
          options: params[:request_options]
        )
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
      #
      # @overload regenerate_receipt_pdf(invoice_id, request_options: {})
      #
      # @param invoice_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Invoice]
      #
      # @see Orb::Models::InvoiceRegenerateReceiptPdfParams
      def regenerate_receipt_pdf(invoice_id, params = {})
        @client.request(
          method: :post,
          path: ["invoices/%1$s/regenerate_receipt_pdf", invoice_id],
          model: Orb::Invoice,
          options: params[:request_options]
        )
      end

      # Resets the invoice's `hosted_invoice_url`. The existing URL stops working
      # immediately and the returned invoice has a new `hosted_invoice_url`.
      #
      # @overload reset_hosted_invoice_url(invoice_id, request_options: {})
      #
      # @param invoice_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Invoice]
      #
      # @see Orb::Models::InvoiceResetHostedInvoiceURLParams
      def reset_hosted_invoice_url(invoice_id, params = {})
        @client.request(
          method: :post,
          path: ["invoices/%1$s/reset_hosted_invoice_url", invoice_id],
          model: Orb::Invoice,
          options: params[:request_options]
        )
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
      #
      # @overload void(invoice_id, request_options: {})
      #
      # @param invoice_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Invoice]
      #
      # @see Orb::Models::InvoiceVoidParams
      def void(invoice_id, params = {})
        @client.request(
          method: :post,
          path: ["invoices/%1$s/void", invoice_id],
          model: Orb::Invoice,
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [Orb::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
