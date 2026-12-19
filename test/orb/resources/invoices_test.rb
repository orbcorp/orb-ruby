# frozen_string_literal: true

require_relative "../test_helper"

class Orb::Test::Resources::InvoicesTest < Orb::Test::ResourceTest
  def test_create_required_params
    response =
      @orb.invoices.create(
        currency: "USD",
        invoice_date: "2019-12-27T18:11:19.117Z",
        line_items: [
          {
            end_date: "2023-09-22",
            item_id: "4khy3nwzktxv7",
            model_type: :unit,
            name: "Line Item Name",
            quantity: 1,
            start_date: "2023-09-22",
            unit_config: {unit_amount: "unit_amount"}
          }
        ]
      )

    assert_pattern do
      response => Orb::Invoice
    end

    assert_pattern do
      response => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Invoice::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        discount: Orb::Internal::Type::Unknown,
        discounts: ^(Orb::Internal::Type::ArrayOf[union: Orb::InvoiceLevelDiscount]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hidden_line_item_count: Integer,
        hosted_invoice_url: String | nil,
        invoice_date: Time,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Invoice::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        line_items: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::LineItem]),
        maximum: Orb::Maximum | nil,
        maximum_amount: String | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        minimum: Orb::Minimum | nil,
        minimum_amount: String | nil,
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Invoice::Status,
        subscription: Orb::SubscriptionMinified | nil,
        subtotal: String,
        sync_failed_at: Time | nil,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean,
        tax_date: Date | nil
      }
    end
  end

  def test_update
    response = @orb.invoices.update("invoice_id")

    assert_pattern do
      response => Orb::Invoice
    end

    assert_pattern do
      response => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Invoice::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        discount: Orb::Internal::Type::Unknown,
        discounts: ^(Orb::Internal::Type::ArrayOf[union: Orb::InvoiceLevelDiscount]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hidden_line_item_count: Integer,
        hosted_invoice_url: String | nil,
        invoice_date: Time,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Invoice::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        line_items: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::LineItem]),
        maximum: Orb::Maximum | nil,
        maximum_amount: String | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        minimum: Orb::Minimum | nil,
        minimum_amount: String | nil,
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Invoice::Status,
        subscription: Orb::SubscriptionMinified | nil,
        subtotal: String,
        sync_failed_at: Time | nil,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean,
        tax_date: Date | nil
      }
    end
  end

  def test_list
    response = @orb.invoices.list

    assert_pattern do
      response => Orb::Internal::Page
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Orb::Invoice
    end

    assert_pattern do
      row => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Invoice::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        discount: Orb::Internal::Type::Unknown,
        discounts: ^(Orb::Internal::Type::ArrayOf[union: Orb::InvoiceLevelDiscount]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hidden_line_item_count: Integer,
        hosted_invoice_url: String | nil,
        invoice_date: Time,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Invoice::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        line_items: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::LineItem]),
        maximum: Orb::Maximum | nil,
        maximum_amount: String | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        minimum: Orb::Minimum | nil,
        minimum_amount: String | nil,
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Invoice::Status,
        subscription: Orb::SubscriptionMinified | nil,
        subtotal: String,
        sync_failed_at: Time | nil,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean,
        tax_date: Date | nil
      }
    end
  end

  def test_delete_line_item_required_params
    response = @orb.invoices.delete_line_item("line_item_id", invoice_id: "invoice_id")

    assert_pattern do
      response => nil
    end
  end

  def test_fetch
    response = @orb.invoices.fetch("invoice_id")

    assert_pattern do
      response => Orb::Invoice
    end

    assert_pattern do
      response => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Invoice::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        discount: Orb::Internal::Type::Unknown,
        discounts: ^(Orb::Internal::Type::ArrayOf[union: Orb::InvoiceLevelDiscount]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hidden_line_item_count: Integer,
        hosted_invoice_url: String | nil,
        invoice_date: Time,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Invoice::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        line_items: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::LineItem]),
        maximum: Orb::Maximum | nil,
        maximum_amount: String | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        minimum: Orb::Minimum | nil,
        minimum_amount: String | nil,
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Invoice::Status,
        subscription: Orb::SubscriptionMinified | nil,
        subtotal: String,
        sync_failed_at: Time | nil,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean,
        tax_date: Date | nil
      }
    end
  end

  def test_fetch_upcoming_required_params
    response = @orb.invoices.fetch_upcoming(subscription_id: "subscription_id")

    assert_pattern do
      response => Orb::Models::InvoiceFetchUpcomingResponse
    end

    assert_pattern do
      response => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Models::InvoiceFetchUpcomingResponse::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Models::InvoiceFetchUpcomingResponse::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Models::InvoiceFetchUpcomingResponse::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        discount: Orb::Internal::Type::Unknown,
        discounts: ^(Orb::Internal::Type::ArrayOf[union: Orb::InvoiceLevelDiscount]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hidden_line_item_count: Integer,
        hosted_invoice_url: String | nil,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Models::InvoiceFetchUpcomingResponse::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        line_items: ^(Orb::Internal::Type::ArrayOf[Orb::Models::InvoiceFetchUpcomingResponse::LineItem]),
        maximum: Orb::Maximum | nil,
        maximum_amount: String | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        minimum: Orb::Minimum | nil,
        minimum_amount: String | nil,
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Models::InvoiceFetchUpcomingResponse::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Models::InvoiceFetchUpcomingResponse::Status,
        subscription: Orb::SubscriptionMinified | nil,
        subtotal: String,
        sync_failed_at: Time | nil,
        target_date: Time,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean
      }
    end
  end

  def test_issue
    response = @orb.invoices.issue("invoice_id")

    assert_pattern do
      response => Orb::Invoice
    end

    assert_pattern do
      response => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Invoice::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        discount: Orb::Internal::Type::Unknown,
        discounts: ^(Orb::Internal::Type::ArrayOf[union: Orb::InvoiceLevelDiscount]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hidden_line_item_count: Integer,
        hosted_invoice_url: String | nil,
        invoice_date: Time,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Invoice::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        line_items: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::LineItem]),
        maximum: Orb::Maximum | nil,
        maximum_amount: String | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        minimum: Orb::Minimum | nil,
        minimum_amount: String | nil,
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Invoice::Status,
        subscription: Orb::SubscriptionMinified | nil,
        subtotal: String,
        sync_failed_at: Time | nil,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean,
        tax_date: Date | nil
      }
    end
  end

  def test_issue_summary
    response = @orb.invoices.issue_summary("invoice_id")

    assert_pattern do
      response => Orb::Models::InvoiceIssueSummaryResponse
    end

    assert_pattern do
      response => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Models::InvoiceIssueSummaryResponse::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Models::InvoiceIssueSummaryResponse::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Models::InvoiceIssueSummaryResponse::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hosted_invoice_url: String | nil,
        invoice_date: Time,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Models::InvoiceIssueSummaryResponse::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Models::InvoiceIssueSummaryResponse::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Models::InvoiceIssueSummaryResponse::Status,
        subscription: Orb::SubscriptionMinified | nil,
        sync_failed_at: Time | nil,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean,
        tax_date: Date | nil
      }
    end
  end

  def test_list_summary
    response = @orb.invoices.list_summary

    assert_pattern do
      response => Orb::Internal::Page
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Orb::Models::InvoiceListSummaryResponse
    end

    assert_pattern do
      row => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Models::InvoiceListSummaryResponse::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Models::InvoiceListSummaryResponse::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Models::InvoiceListSummaryResponse::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hosted_invoice_url: String | nil,
        invoice_date: Time,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Models::InvoiceListSummaryResponse::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Models::InvoiceListSummaryResponse::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Models::InvoiceListSummaryResponse::Status,
        subscription: Orb::SubscriptionMinified | nil,
        sync_failed_at: Time | nil,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean,
        tax_date: Date | nil
      }
    end
  end

  def test_mark_paid_required_params
    response = @orb.invoices.mark_paid("invoice_id", payment_received_date: "2023-09-22")

    assert_pattern do
      response => Orb::Invoice
    end

    assert_pattern do
      response => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Invoice::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        discount: Orb::Internal::Type::Unknown,
        discounts: ^(Orb::Internal::Type::ArrayOf[union: Orb::InvoiceLevelDiscount]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hidden_line_item_count: Integer,
        hosted_invoice_url: String | nil,
        invoice_date: Time,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Invoice::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        line_items: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::LineItem]),
        maximum: Orb::Maximum | nil,
        maximum_amount: String | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        minimum: Orb::Minimum | nil,
        minimum_amount: String | nil,
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Invoice::Status,
        subscription: Orb::SubscriptionMinified | nil,
        subtotal: String,
        sync_failed_at: Time | nil,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean,
        tax_date: Date | nil
      }
    end
  end

  def test_pay
    response = @orb.invoices.pay("invoice_id")

    assert_pattern do
      response => Orb::Invoice
    end

    assert_pattern do
      response => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Invoice::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        discount: Orb::Internal::Type::Unknown,
        discounts: ^(Orb::Internal::Type::ArrayOf[union: Orb::InvoiceLevelDiscount]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hidden_line_item_count: Integer,
        hosted_invoice_url: String | nil,
        invoice_date: Time,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Invoice::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        line_items: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::LineItem]),
        maximum: Orb::Maximum | nil,
        maximum_amount: String | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        minimum: Orb::Minimum | nil,
        minimum_amount: String | nil,
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Invoice::Status,
        subscription: Orb::SubscriptionMinified | nil,
        subtotal: String,
        sync_failed_at: Time | nil,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean,
        tax_date: Date | nil
      }
    end
  end

  def test_regenerate_invoice_pdf
    response = @orb.invoices.regenerate_invoice_pdf("invoice_id")

    assert_pattern do
      response => Orb::Invoice
    end

    assert_pattern do
      response => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Invoice::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        discount: Orb::Internal::Type::Unknown,
        discounts: ^(Orb::Internal::Type::ArrayOf[union: Orb::InvoiceLevelDiscount]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hidden_line_item_count: Integer,
        hosted_invoice_url: String | nil,
        invoice_date: Time,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Invoice::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        line_items: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::LineItem]),
        maximum: Orb::Maximum | nil,
        maximum_amount: String | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        minimum: Orb::Minimum | nil,
        minimum_amount: String | nil,
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Invoice::Status,
        subscription: Orb::SubscriptionMinified | nil,
        subtotal: String,
        sync_failed_at: Time | nil,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean,
        tax_date: Date | nil
      }
    end
  end

  def test_regenerate_receipt_pdf
    response = @orb.invoices.regenerate_receipt_pdf("invoice_id")

    assert_pattern do
      response => Orb::Invoice
    end

    assert_pattern do
      response => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Invoice::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        discount: Orb::Internal::Type::Unknown,
        discounts: ^(Orb::Internal::Type::ArrayOf[union: Orb::InvoiceLevelDiscount]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hidden_line_item_count: Integer,
        hosted_invoice_url: String | nil,
        invoice_date: Time,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Invoice::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        line_items: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::LineItem]),
        maximum: Orb::Maximum | nil,
        maximum_amount: String | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        minimum: Orb::Minimum | nil,
        minimum_amount: String | nil,
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Invoice::Status,
        subscription: Orb::SubscriptionMinified | nil,
        subtotal: String,
        sync_failed_at: Time | nil,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean,
        tax_date: Date | nil
      }
    end
  end

  def test_reset_hosted_invoice_url
    response = @orb.invoices.reset_hosted_invoice_url("invoice_id")

    assert_pattern do
      response => Orb::Invoice
    end

    assert_pattern do
      response => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Invoice::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        discount: Orb::Internal::Type::Unknown,
        discounts: ^(Orb::Internal::Type::ArrayOf[union: Orb::InvoiceLevelDiscount]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hidden_line_item_count: Integer,
        hosted_invoice_url: String | nil,
        invoice_date: Time,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Invoice::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        line_items: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::LineItem]),
        maximum: Orb::Maximum | nil,
        maximum_amount: String | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        minimum: Orb::Minimum | nil,
        minimum_amount: String | nil,
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Invoice::Status,
        subscription: Orb::SubscriptionMinified | nil,
        subtotal: String,
        sync_failed_at: Time | nil,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean,
        tax_date: Date | nil
      }
    end
  end

  def test_void
    response = @orb.invoices.void("invoice_id")

    assert_pattern do
      response => Orb::Invoice
    end

    assert_pattern do
      response => {
        id: String,
        amount_due: String,
        auto_collection: Orb::Invoice::AutoCollection,
        billing_address: Orb::Address | nil,
        billing_entity_id: String | nil,
        created_at: Time,
        credit_notes: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CreditNote]),
        currency: String,
        customer: Orb::CustomerMinified,
        customer_balance_transactions: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::CustomerBalanceTransaction]),
        customer_tax_id: Orb::CustomerTaxID | nil,
        customer_tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        discount: Orb::Internal::Type::Unknown,
        discounts: ^(Orb::Internal::Type::ArrayOf[union: Orb::InvoiceLevelDiscount]),
        due_date: Time | nil,
        eligible_to_issue_at: Time | nil,
        hidden_line_item_count: Integer,
        hosted_invoice_url: String | nil,
        invoice_date: Time,
        invoice_number: String,
        invoice_pdf: String | nil,
        invoice_source: Orb::Invoice::InvoiceSource,
        issue_failed_at: Time | nil,
        issued_at: Time | nil,
        line_items: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::LineItem]),
        maximum: Orb::Maximum | nil,
        maximum_amount: String | nil,
        memo: String | nil,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        minimum: Orb::Minimum | nil,
        minimum_amount: String | nil,
        paid_at: Time | nil,
        payment_attempts: ^(Orb::Internal::Type::ArrayOf[Orb::Invoice::PaymentAttempt]),
        payment_failed_at: Time | nil,
        payment_received_at: Time | nil,
        payment_started_at: Time | nil,
        scheduled_issue_at: Time | nil,
        service_period_end: Time | nil,
        service_period_start: Time | nil,
        shipping_address: Orb::Address | nil,
        status: Orb::Invoice::Status,
        subscription: Orb::SubscriptionMinified | nil,
        subtotal: String,
        sync_failed_at: Time | nil,
        total: String,
        voided_at: Time | nil,
        will_auto_issue: Orb::Internal::Type::Boolean,
        tax_date: Date | nil
      }
    end
  end
end
