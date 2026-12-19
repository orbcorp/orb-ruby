# frozen_string_literal: true

require_relative "../test_helper"

class Orb::Test::Resources::CustomersTest < Orb::Test::ResourceTest
  def test_create_required_params
    response = @orb.customers.create(email: "dev@stainless.com", name: "x")

    assert_pattern do
      response => Orb::Customer
    end

    assert_pattern do
      response => {
        id: String,
        additional_emails: ^(Orb::Internal::Type::ArrayOf[String]),
        auto_collection: Orb::Internal::Type::Boolean,
        auto_issuance: Orb::Internal::Type::Boolean | nil,
        balance: String,
        billing_address: Orb::Address | nil,
        created_at: Time,
        currency: String | nil,
        email: String,
        email_delivery: Orb::Internal::Type::Boolean,
        exempt_from_automated_tax: Orb::Internal::Type::Boolean | nil,
        external_customer_id: String | nil,
        hierarchy: Orb::Customer::Hierarchy,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        name: String,
        payment_provider: Orb::Customer::PaymentProvider | nil,
        payment_provider_id: String | nil,
        portal_url: String | nil,
        shipping_address: Orb::Address | nil,
        tax_id: Orb::CustomerTaxID | nil,
        tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        timezone: String,
        accounting_sync_configuration: Orb::Customer::AccountingSyncConfiguration | nil,
        automatic_tax_enabled: Orb::Internal::Type::Boolean | nil,
        billing_entity_id: String | nil,
        default_payment_method: Orb::Customer::DefaultPaymentMethod | nil,
        invoicing_provider_configuration: Orb::Customer::InvoicingProviderConfiguration | nil,
        payment_configuration: Orb::Customer::PaymentConfiguration | nil,
        reporting_configuration: Orb::Customer::ReportingConfiguration | nil
      }
    end
  end

  def test_update
    response = @orb.customers.update("customer_id")

    assert_pattern do
      response => Orb::Customer
    end

    assert_pattern do
      response => {
        id: String,
        additional_emails: ^(Orb::Internal::Type::ArrayOf[String]),
        auto_collection: Orb::Internal::Type::Boolean,
        auto_issuance: Orb::Internal::Type::Boolean | nil,
        balance: String,
        billing_address: Orb::Address | nil,
        created_at: Time,
        currency: String | nil,
        email: String,
        email_delivery: Orb::Internal::Type::Boolean,
        exempt_from_automated_tax: Orb::Internal::Type::Boolean | nil,
        external_customer_id: String | nil,
        hierarchy: Orb::Customer::Hierarchy,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        name: String,
        payment_provider: Orb::Customer::PaymentProvider | nil,
        payment_provider_id: String | nil,
        portal_url: String | nil,
        shipping_address: Orb::Address | nil,
        tax_id: Orb::CustomerTaxID | nil,
        tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        timezone: String,
        accounting_sync_configuration: Orb::Customer::AccountingSyncConfiguration | nil,
        automatic_tax_enabled: Orb::Internal::Type::Boolean | nil,
        billing_entity_id: String | nil,
        default_payment_method: Orb::Customer::DefaultPaymentMethod | nil,
        invoicing_provider_configuration: Orb::Customer::InvoicingProviderConfiguration | nil,
        payment_configuration: Orb::Customer::PaymentConfiguration | nil,
        reporting_configuration: Orb::Customer::ReportingConfiguration | nil
      }
    end
  end

  def test_list
    response = @orb.customers.list

    assert_pattern do
      response => Orb::Internal::Page
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Orb::Customer
    end

    assert_pattern do
      row => {
        id: String,
        additional_emails: ^(Orb::Internal::Type::ArrayOf[String]),
        auto_collection: Orb::Internal::Type::Boolean,
        auto_issuance: Orb::Internal::Type::Boolean | nil,
        balance: String,
        billing_address: Orb::Address | nil,
        created_at: Time,
        currency: String | nil,
        email: String,
        email_delivery: Orb::Internal::Type::Boolean,
        exempt_from_automated_tax: Orb::Internal::Type::Boolean | nil,
        external_customer_id: String | nil,
        hierarchy: Orb::Customer::Hierarchy,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        name: String,
        payment_provider: Orb::Customer::PaymentProvider | nil,
        payment_provider_id: String | nil,
        portal_url: String | nil,
        shipping_address: Orb::Address | nil,
        tax_id: Orb::CustomerTaxID | nil,
        tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        timezone: String,
        accounting_sync_configuration: Orb::Customer::AccountingSyncConfiguration | nil,
        automatic_tax_enabled: Orb::Internal::Type::Boolean | nil,
        billing_entity_id: String | nil,
        default_payment_method: Orb::Customer::DefaultPaymentMethod | nil,
        invoicing_provider_configuration: Orb::Customer::InvoicingProviderConfiguration | nil,
        payment_configuration: Orb::Customer::PaymentConfiguration | nil,
        reporting_configuration: Orb::Customer::ReportingConfiguration | nil
      }
    end
  end

  def test_delete
    response = @orb.customers.delete("customer_id")

    assert_pattern do
      response => nil
    end
  end

  def test_create_portal_session
    response = @orb.customers.create_portal_session("customer_id")

    assert_pattern do
      response => Orb::Models::CustomerCreatePortalSessionResponse
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        customer_id: String,
        expires_at: Time | nil,
        url: String
      }
    end
  end

  def test_create_portal_session_by_external_id
    response = @orb.customers.create_portal_session_by_external_id("external_customer_id")

    assert_pattern do
      response => Orb::Models::CustomerCreatePortalSessionByExternalIDResponse
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        customer_id: String,
        expires_at: Time | nil,
        url: String
      }
    end
  end

  def test_fetch
    response = @orb.customers.fetch("customer_id")

    assert_pattern do
      response => Orb::Customer
    end

    assert_pattern do
      response => {
        id: String,
        additional_emails: ^(Orb::Internal::Type::ArrayOf[String]),
        auto_collection: Orb::Internal::Type::Boolean,
        auto_issuance: Orb::Internal::Type::Boolean | nil,
        balance: String,
        billing_address: Orb::Address | nil,
        created_at: Time,
        currency: String | nil,
        email: String,
        email_delivery: Orb::Internal::Type::Boolean,
        exempt_from_automated_tax: Orb::Internal::Type::Boolean | nil,
        external_customer_id: String | nil,
        hierarchy: Orb::Customer::Hierarchy,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        name: String,
        payment_provider: Orb::Customer::PaymentProvider | nil,
        payment_provider_id: String | nil,
        portal_url: String | nil,
        shipping_address: Orb::Address | nil,
        tax_id: Orb::CustomerTaxID | nil,
        tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        timezone: String,
        accounting_sync_configuration: Orb::Customer::AccountingSyncConfiguration | nil,
        automatic_tax_enabled: Orb::Internal::Type::Boolean | nil,
        billing_entity_id: String | nil,
        default_payment_method: Orb::Customer::DefaultPaymentMethod | nil,
        invoicing_provider_configuration: Orb::Customer::InvoicingProviderConfiguration | nil,
        payment_configuration: Orb::Customer::PaymentConfiguration | nil,
        reporting_configuration: Orb::Customer::ReportingConfiguration | nil
      }
    end
  end

  def test_fetch_by_external_id
    response = @orb.customers.fetch_by_external_id("external_customer_id")

    assert_pattern do
      response => Orb::Customer
    end

    assert_pattern do
      response => {
        id: String,
        additional_emails: ^(Orb::Internal::Type::ArrayOf[String]),
        auto_collection: Orb::Internal::Type::Boolean,
        auto_issuance: Orb::Internal::Type::Boolean | nil,
        balance: String,
        billing_address: Orb::Address | nil,
        created_at: Time,
        currency: String | nil,
        email: String,
        email_delivery: Orb::Internal::Type::Boolean,
        exempt_from_automated_tax: Orb::Internal::Type::Boolean | nil,
        external_customer_id: String | nil,
        hierarchy: Orb::Customer::Hierarchy,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        name: String,
        payment_provider: Orb::Customer::PaymentProvider | nil,
        payment_provider_id: String | nil,
        portal_url: String | nil,
        shipping_address: Orb::Address | nil,
        tax_id: Orb::CustomerTaxID | nil,
        tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        timezone: String,
        accounting_sync_configuration: Orb::Customer::AccountingSyncConfiguration | nil,
        automatic_tax_enabled: Orb::Internal::Type::Boolean | nil,
        billing_entity_id: String | nil,
        default_payment_method: Orb::Customer::DefaultPaymentMethod | nil,
        invoicing_provider_configuration: Orb::Customer::InvoicingProviderConfiguration | nil,
        payment_configuration: Orb::Customer::PaymentConfiguration | nil,
        reporting_configuration: Orb::Customer::ReportingConfiguration | nil
      }
    end
  end

  def test_reset_portal_url
    response = @orb.customers.reset_portal_url("customer_id")

    assert_pattern do
      response => Orb::Customer
    end

    assert_pattern do
      response => {
        id: String,
        additional_emails: ^(Orb::Internal::Type::ArrayOf[String]),
        auto_collection: Orb::Internal::Type::Boolean,
        auto_issuance: Orb::Internal::Type::Boolean | nil,
        balance: String,
        billing_address: Orb::Address | nil,
        created_at: Time,
        currency: String | nil,
        email: String,
        email_delivery: Orb::Internal::Type::Boolean,
        exempt_from_automated_tax: Orb::Internal::Type::Boolean | nil,
        external_customer_id: String | nil,
        hierarchy: Orb::Customer::Hierarchy,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        name: String,
        payment_provider: Orb::Customer::PaymentProvider | nil,
        payment_provider_id: String | nil,
        portal_url: String | nil,
        shipping_address: Orb::Address | nil,
        tax_id: Orb::CustomerTaxID | nil,
        tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        timezone: String,
        accounting_sync_configuration: Orb::Customer::AccountingSyncConfiguration | nil,
        automatic_tax_enabled: Orb::Internal::Type::Boolean | nil,
        billing_entity_id: String | nil,
        default_payment_method: Orb::Customer::DefaultPaymentMethod | nil,
        invoicing_provider_configuration: Orb::Customer::InvoicingProviderConfiguration | nil,
        payment_configuration: Orb::Customer::PaymentConfiguration | nil,
        reporting_configuration: Orb::Customer::ReportingConfiguration | nil
      }
    end
  end

  def test_reset_portal_url_by_external_id
    response = @orb.customers.reset_portal_url_by_external_id("external_customer_id")

    assert_pattern do
      response => Orb::Customer
    end

    assert_pattern do
      response => {
        id: String,
        additional_emails: ^(Orb::Internal::Type::ArrayOf[String]),
        auto_collection: Orb::Internal::Type::Boolean,
        auto_issuance: Orb::Internal::Type::Boolean | nil,
        balance: String,
        billing_address: Orb::Address | nil,
        created_at: Time,
        currency: String | nil,
        email: String,
        email_delivery: Orb::Internal::Type::Boolean,
        exempt_from_automated_tax: Orb::Internal::Type::Boolean | nil,
        external_customer_id: String | nil,
        hierarchy: Orb::Customer::Hierarchy,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        name: String,
        payment_provider: Orb::Customer::PaymentProvider | nil,
        payment_provider_id: String | nil,
        portal_url: String | nil,
        shipping_address: Orb::Address | nil,
        tax_id: Orb::CustomerTaxID | nil,
        tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        timezone: String,
        accounting_sync_configuration: Orb::Customer::AccountingSyncConfiguration | nil,
        automatic_tax_enabled: Orb::Internal::Type::Boolean | nil,
        billing_entity_id: String | nil,
        default_payment_method: Orb::Customer::DefaultPaymentMethod | nil,
        invoicing_provider_configuration: Orb::Customer::InvoicingProviderConfiguration | nil,
        payment_configuration: Orb::Customer::PaymentConfiguration | nil,
        reporting_configuration: Orb::Customer::ReportingConfiguration | nil
      }
    end
  end

  def test_sync_payment_methods_from_gateway
    response = @orb.customers.sync_payment_methods_from_gateway("customer_id")

    assert_pattern do
      response => nil
    end
  end

  def test_sync_payment_methods_from_gateway_by_external_customer_id
    response =
      @orb.customers.sync_payment_methods_from_gateway_by_external_customer_id("external_customer_id")

    assert_pattern do
      response => nil
    end
  end

  def test_update_by_external_id
    response = @orb.customers.update_by_external_id("external_customer_id")

    assert_pattern do
      response => Orb::Customer
    end

    assert_pattern do
      response => {
        id: String,
        additional_emails: ^(Orb::Internal::Type::ArrayOf[String]),
        auto_collection: Orb::Internal::Type::Boolean,
        auto_issuance: Orb::Internal::Type::Boolean | nil,
        balance: String,
        billing_address: Orb::Address | nil,
        created_at: Time,
        currency: String | nil,
        email: String,
        email_delivery: Orb::Internal::Type::Boolean,
        exempt_from_automated_tax: Orb::Internal::Type::Boolean | nil,
        external_customer_id: String | nil,
        hierarchy: Orb::Customer::Hierarchy,
        metadata: ^(Orb::Internal::Type::HashOf[String]),
        name: String,
        payment_provider: Orb::Customer::PaymentProvider | nil,
        payment_provider_id: String | nil,
        portal_url: String | nil,
        shipping_address: Orb::Address | nil,
        tax_id: Orb::CustomerTaxID | nil,
        tax_ids: ^(Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID]),
        timezone: String,
        accounting_sync_configuration: Orb::Customer::AccountingSyncConfiguration | nil,
        automatic_tax_enabled: Orb::Internal::Type::Boolean | nil,
        billing_entity_id: String | nil,
        default_payment_method: Orb::Customer::DefaultPaymentMethod | nil,
        invoicing_provider_configuration: Orb::Customer::InvoicingProviderConfiguration | nil,
        payment_configuration: Orb::Customer::PaymentConfiguration | nil,
        reporting_configuration: Orb::Customer::ReportingConfiguration | nil
      }
    end
  end
end
