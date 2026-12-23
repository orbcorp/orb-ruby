# frozen_string_literal: true

module Orb
  module Resources
    # A customer is a buyer of your products, and the other party to the billing
    # relationship.
    #
    # In Orb, customers are assigned system generated identifiers automatically, but
    # it's often desirable to have these match existing identifiers in your system. To
    # avoid having to denormalize Orb ID information, you can pass in an
    # `external_customer_id` with your own identifier. See
    # [Customer ID Aliases](/events-and-metrics/customer-aliases) for further
    # information about how these aliases work in Orb.
    #
    # In addition to having an identifier in your system, a customer may exist in a
    # payment provider solution like Stripe. Use the `payment_provider_id` and the
    # `payment_provider` enum field to express this mapping.
    #
    # A customer also has a timezone (from the standard
    # [IANA timezone database](https://www.iana.org/time-zones)), which defaults to
    # your account's timezone. See [Timezone localization](/essentials/timezones) for
    # information on what this timezone parameter influences within Orb.
    class Customers
      # A customer is a buyer of your products, and the other party to the billing
      # relationship.
      #
      # In Orb, customers are assigned system generated identifiers automatically, but
      # it's often desirable to have these match existing identifiers in your system. To
      # avoid having to denormalize Orb ID information, you can pass in an
      # `external_customer_id` with your own identifier. See
      # [Customer ID Aliases](/events-and-metrics/customer-aliases) for further
      # information about how these aliases work in Orb.
      #
      # In addition to having an identifier in your system, a customer may exist in a
      # payment provider solution like Stripe. Use the `payment_provider_id` and the
      # `payment_provider` enum field to express this mapping.
      #
      # A customer also has a timezone (from the standard
      # [IANA timezone database](https://www.iana.org/time-zones)), which defaults to
      # your account's timezone. See [Timezone localization](/essentials/timezones) for
      # information on what this timezone parameter influences within Orb.
      # @return [Orb::Resources::Customers::Costs]
      attr_reader :costs

      # The [Credit Ledger Entry resource](/product-catalog/prepurchase) models prepaid
      # credits within Orb.
      # @return [Orb::Resources::Customers::Credits]
      attr_reader :credits

      # A customer is a buyer of your products, and the other party to the billing
      # relationship.
      #
      # In Orb, customers are assigned system generated identifiers automatically, but
      # it's often desirable to have these match existing identifiers in your system. To
      # avoid having to denormalize Orb ID information, you can pass in an
      # `external_customer_id` with your own identifier. See
      # [Customer ID Aliases](/events-and-metrics/customer-aliases) for further
      # information about how these aliases work in Orb.
      #
      # In addition to having an identifier in your system, a customer may exist in a
      # payment provider solution like Stripe. Use the `payment_provider_id` and the
      # `payment_provider` enum field to express this mapping.
      #
      # A customer also has a timezone (from the standard
      # [IANA timezone database](https://www.iana.org/time-zones)), which defaults to
      # your account's timezone. See [Timezone localization](/essentials/timezones) for
      # information on what this timezone parameter influences within Orb.
      # @return [Orb::Resources::Customers::BalanceTransactions]
      attr_reader :balance_transactions

      # A customer is a buyer of your products, and the other party to the billing
      # relationship.
      #
      # In Orb, customers are assigned system generated identifiers automatically, but
      # it's often desirable to have these match existing identifiers in your system. To
      # avoid having to denormalize Orb ID information, you can pass in an
      # `external_customer_id` with your own identifier. See
      # [Customer ID Aliases](/events-and-metrics/customer-aliases) for further
      # information about how these aliases work in Orb.
      #
      # In addition to having an identifier in your system, a customer may exist in a
      # payment provider solution like Stripe. Use the `payment_provider_id` and the
      # `payment_provider` enum field to express this mapping.
      #
      # A customer also has a timezone (from the standard
      # [IANA timezone database](https://www.iana.org/time-zones)), which defaults to
      # your account's timezone. See [Timezone localization](/essentials/timezones) for
      # information on what this timezone parameter influences within Orb.
      # @return [Orb::Resources::Customers::PaymentGatewayConnections]
      attr_reader :payment_gateway_connections

      # Some parameter documentations has been truncated, see
      # {Orb::Models::CustomerCreateParams} for more details.
      #
      # This operation is used to create an Orb customer, who is party to the core
      # billing relationship. See [Customer](/core-concepts##customer) for an overview
      # of the customer resource.
      #
      # This endpoint is critical in the following Orb functionality:
      #
      # - Automated charges can be configured by setting `payment_provider` and
      #   `payment_provider_id` to automatically issue invoices
      # - [Customer ID Aliases](/events-and-metrics/customer-aliases) can be configured
      #   by setting `external_customer_id`
      # - [Timezone localization](/essentials/timezones) can be configured on a
      #   per-customer basis by setting the `timezone` parameter
      #
      # @overload create(email:, name:, accounting_sync_configuration: nil, additional_emails: nil, auto_collection: nil, auto_issuance: nil, billing_address: nil, billing_entity_id: nil, currency: nil, email_delivery: nil, external_customer_id: nil, hierarchy: nil, invoicing_provider_configuration: nil, metadata: nil, payment_configuration: nil, payment_provider: nil, payment_provider_id: nil, reporting_configuration: nil, shipping_address: nil, tax_configuration: nil, tax_id: nil, tax_ids: nil, timezone: nil, request_options: {})
      #
      # @param email [String] A valid customer email, to be used for notifications. When Orb triggers payment
      #
      # @param name [String] The full name of the customer
      #
      # @param accounting_sync_configuration [Orb::Models::NewAccountingSyncConfiguration, nil]
      #
      # @param additional_emails [Array<String>, nil] Additional email addresses for this customer. If populated, these email addresse
      #
      # @param auto_collection [Boolean, nil] Used to determine if invoices for this customer will automatically attempt to ch
      #
      # @param auto_issuance [Boolean, nil] Used to determine if invoices for this customer will be automatically issued. If
      #
      # @param billing_address [Orb::Models::AddressInput, nil]
      #
      # @param billing_entity_id [String, nil] The Orb ID of the active billing entity to set as this customer's default entity
      #
      # @param currency [String, nil] An ISO 4217 currency string used for the customer's invoices and balance. If not
      #
      # @param email_delivery [Boolean, nil]
      #
      # @param external_customer_id [String, nil] An optional user-defined ID for this customer resource, used throughout the syst
      #
      # @param hierarchy [Orb::Models::CustomerHierarchyConfig, nil] The hierarchical relationships for this customer.
      #
      # @param invoicing_provider_configuration [Orb::Models::CustomerCreateParams::InvoicingProviderConfiguration, nil] Settings Orb passes to a third-party invoicing provider (currently Stripe Invoic
      #
      # @param metadata [Hash{Symbol=>String, nil}, nil] User-specified key/value pairs for the resource. Individual keys can be removed
      #
      # @param payment_configuration [Orb::Models::CustomerCreateParams::PaymentConfiguration, nil] Payment configuration for the customer, applicable when using Orb Invoicing with
      #
      # @param payment_provider [Symbol, Orb::Models::CustomerCreateParams::PaymentProvider, nil] This is used for creating charges or invoices in an external system via Orb. Whe
      #
      # @param payment_provider_id [String, nil] The ID of this customer in an external payments solution, such as Stripe. This i
      #
      # @param reporting_configuration [Orb::Models::NewReportingConfiguration, nil]
      #
      # @param shipping_address [Orb::Models::AddressInput, nil]
      #
      # @param tax_configuration [Orb::Models::NewAvalaraTaxConfiguration, Orb::Models::NewTaxJarConfiguration, Orb::Models::NewSphereConfiguration, Orb::Models::CustomerCreateParams::TaxConfiguration::Numeral, Orb::Models::CustomerCreateParams::TaxConfiguration::Anrok, Orb::Models::CustomerCreateParams::TaxConfiguration::Stripe, Orb::Models::CustomerCreateParams::TaxConfiguration::Taxwire, nil]
      #
      # @param tax_id [Orb::Models::CustomerTaxID, nil] Tax IDs are commonly required to be displayed on customer invoices, which are ad
      #
      # @param tax_ids [Array<Orb::Models::CustomerTaxID>, nil] Every tax ID for a customer that holds more than one, for example a federal and
      #
      # @param timezone [String, nil] A timezone identifier from the IANA timezone database, such as `"America/Los_Ang
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Customer]
      #
      # @see Orb::Models::CustomerCreateParams
      def create(params)
        parsed, options = Orb::CustomerCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "customers",
          body: parsed,
          model: Orb::Customer,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::CustomerUpdateParams} for more details.
      #
      # This endpoint can be used to update the `payment_provider`,
      # `payment_provider_id`, `name`, `email`, `email_delivery`, `tax_id`,
      # `auto_collection`, `metadata`, `shipping_address`, `billing_address`,
      # `additional_emails`, and `currency` of an existing customer. `currency` can only
      # be set if it has not already been set on the customer. Other fields on a
      # customer are currently immutable.
      #
      # @overload update(customer_id, accounting_sync_configuration: nil, additional_emails: nil, auto_collection: nil, auto_issuance: nil, billing_address: nil, billing_entity_id: nil, currency: nil, default_payment_method_id: nil, email: nil, email_delivery: nil, external_customer_id: nil, hierarchy: nil, invoicing_provider_configuration: nil, metadata: nil, name: nil, payment_configuration: nil, payment_provider: nil, payment_provider_id: nil, reporting_configuration: nil, shipping_address: nil, tax_configuration: nil, tax_id: nil, tax_ids: nil, request_options: {})
      #
      # @param customer_id [String]
      #
      # @param accounting_sync_configuration [Orb::Models::NewAccountingSyncConfiguration, nil]
      #
      # @param additional_emails [Array<String>, nil] Additional email addresses for this customer. If populated, these email addresse
      #
      # @param auto_collection [Boolean, nil] Used to determine if invoices for this customer will automatically attempt to ch
      #
      # @param auto_issuance [Boolean, nil] Used to determine if invoices for this customer will be automatically issued. If
      #
      # @param billing_address [Orb::Models::AddressInput, nil]
      #
      # @param billing_entity_id [String, nil] The Orb ID of the active billing entity to set as this customer's default entity
      #
      # @param currency [String, nil] An ISO 4217 currency string used for the customer's invoices and balance. This c
      #
      # @param default_payment_method_id [String, nil] The Orb ID of the payment method to set as this customer's default. Pass `null`
      #
      # @param email [String, nil] A valid customer email, to be used for invoicing and notifications.
      #
      # @param email_delivery [Boolean, nil]
      #
      # @param external_customer_id [String, nil] The external customer ID. This can only be set if the customer has no existing e
      #
      # @param hierarchy [Orb::Models::CustomerHierarchyConfig, nil] The hierarchical relationships for this customer.
      #
      # @param invoicing_provider_configuration [Orb::Models::CustomerUpdateParams::InvoicingProviderConfiguration, nil] Settings Orb passes to a third-party invoicing provider (currently Stripe Invoic
      #
      # @param metadata [Hash{Symbol=>String, nil}, nil] User-specified key/value pairs for the resource. Individual keys can be removed
      #
      # @param name [String, nil] The full name of the customer
      #
      # @param payment_configuration [Orb::Models::CustomerUpdateParams::PaymentConfiguration, nil] Payment configuration for the customer, applicable when using Orb Invoicing with
      #
      # @param payment_provider [Symbol, Orb::Models::CustomerUpdateParams::PaymentProvider, nil] This is used for creating charges or invoices in an external system via Orb. Whe
      #
      # @param payment_provider_id [String, nil] The ID of this customer in an external payments solution, such as Stripe. This i
      #
      # @param reporting_configuration [Orb::Models::NewReportingConfiguration, nil]
      #
      # @param shipping_address [Orb::Models::AddressInput, nil]
      #
      # @param tax_configuration [Orb::Models::NewAvalaraTaxConfiguration, Orb::Models::NewTaxJarConfiguration, Orb::Models::NewSphereConfiguration, Orb::Models::CustomerUpdateParams::TaxConfiguration::Numeral, Orb::Models::CustomerUpdateParams::TaxConfiguration::Anrok, Orb::Models::CustomerUpdateParams::TaxConfiguration::Stripe, Orb::Models::CustomerUpdateParams::TaxConfiguration::Taxwire, nil]
      #
      # @param tax_id [Orb::Models::CustomerTaxID, nil] Tax IDs are commonly required to be displayed on customer invoices, which are ad
      #
      # @param tax_ids [Array<Orb::Models::CustomerTaxID>, nil] Every tax ID for a customer that holds more than one, for example a federal and
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Customer]
      #
      # @see Orb::Models::CustomerUpdateParams
      def update(customer_id, params = {})
        parsed, options = Orb::CustomerUpdateParams.dump_request(params)
        @client.request(
          method: :put,
          path: ["customers/%1$s", customer_id],
          body: parsed,
          model: Orb::Customer,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::CustomerListParams} for more details.
      #
      # This endpoint returns a list of all customers for an account. The list of
      # customers is ordered starting from the most recently created customer. This
      # endpoint follows Orb's
      # [standardized pagination format](/api-reference/pagination).
      #
      # See [Customer](/core-concepts##customer) for an overview of the customer model.
      #
      # @overload list(created_at_gt: nil, created_at_gte: nil, created_at_lt: nil, created_at_lte: nil, cursor: nil, limit: nil, request_options: {})
      #
      # @param created_at_gt [Time, nil]
      #
      # @param created_at_gte [Time, nil]
      #
      # @param created_at_lt [Time, nil]
      #
      # @param created_at_lte [Time, nil]
      #
      # @param cursor [String, nil] Cursor for pagination. This can be populated by the `next_cursor` value returned
      #
      # @param limit [Integer] The number of items to fetch. Defaults to 20.
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Internal::Page<Orb::Models::Customer>]
      #
      # @see Orb::Models::CustomerListParams
      def list(params = {})
        parsed, options = Orb::CustomerListParams.dump_request(params)
        query = Orb::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "customers",
          query: query.transform_keys(
            created_at_gt: "created_at[gt]",
            created_at_gte: "created_at[gte]",
            created_at_lt: "created_at[lt]",
            created_at_lte: "created_at[lte]"
          ),
          page: Orb::Internal::Page,
          model: Orb::Customer,
          options: options
        )
      end

      # This performs a deletion of this customer, its subscriptions, and its invoices.
      # In live mode, customers with issued invoices cannot be deleted. This operation
      # is irreversible. Note that this is a _soft_ deletion, but the data will be
      # inaccessible through the API and Orb dashboard.
      #
      # For a hard-deletion, please reach out to the Orb team directly.
      #
      # **Note**: This operation happens asynchronously and can be expected to take a
      # few minutes to propagate to related resources. However, querying for the
      # customer on subsequent GET requests while deletion is in process will reflect
      # its deletion.
      #
      # @overload delete(customer_id, request_options: {})
      #
      # @param customer_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Orb::Models::CustomerDeleteParams
      def delete(customer_id, params = {})
        @client.request(
          method: :delete,
          path: ["customers/%1$s", customer_id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::CustomerCreatePortalSessionParams} for more details.
      #
      # Creates a portal session for the customer, returning a short-lived URL that
      # provides authenticated access to the customer's billing portal. The session
      # expires after `expires_in_minutes` (default 60, max 180). By default, creating a
      # new session invalidates any other active portal sessions for the customer; pass
      # `invalidate_existing=false` to allow concurrent sessions.
      #
      # @overload create_portal_session(customer_id, expires_in_minutes: nil, invalidate_existing: nil, request_options: {})
      #
      # @param customer_id [String]
      #
      # @param expires_in_minutes [Integer] Duration in minutes until the portal session expires. Defaults to 60. Maximum 18
      #
      # @param invalidate_existing [Boolean] When true (default), creating this session soft-deletes any other active portal
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::CustomerCreatePortalSessionResponse]
      #
      # @see Orb::Models::CustomerCreatePortalSessionParams
      def create_portal_session(customer_id, params = {})
        parsed, options = Orb::CustomerCreatePortalSessionParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["customers/%1$s/portal_sessions", customer_id],
          body: parsed,
          model: Orb::Models::CustomerCreatePortalSessionResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::CustomerCreatePortalSessionByExternalIDParams} for more details.
      #
      # Creates a portal session for the customer, returning a short-lived URL that
      # provides authenticated access to the customer's billing portal. The session
      # expires after `expires_in_minutes` (default 60, max 180). By default, creating a
      # new session invalidates any other active portal sessions for the customer; pass
      # `invalidate_existing=false` to allow concurrent sessions.
      #
      # @overload create_portal_session_by_external_id(external_customer_id, expires_in_minutes: nil, invalidate_existing: nil, request_options: {})
      #
      # @param external_customer_id [String]
      #
      # @param expires_in_minutes [Integer] Duration in minutes until the portal session expires. Defaults to 60. Maximum 18
      #
      # @param invalidate_existing [Boolean] When true (default), creating this session soft-deletes any other active portal
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::CustomerCreatePortalSessionByExternalIDResponse]
      #
      # @see Orb::Models::CustomerCreatePortalSessionByExternalIDParams
      def create_portal_session_by_external_id(external_customer_id, params = {})
        parsed, options = Orb::CustomerCreatePortalSessionByExternalIDParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["customers/external_customer_id/%1$s/portal_sessions", external_customer_id],
          body: parsed,
          model: Orb::Models::CustomerCreatePortalSessionByExternalIDResponse,
          options: options
        )
      end

      # This endpoint is used to fetch customer details given an identifier. If the
      # `Customer` is in the process of being deleted, only the properties `id` and
      # `deleted: true` will be returned.
      #
      # See the [Customer resource](/core-concepts#customer) for a full discussion of
      # the Customer model.
      #
      # @overload fetch(customer_id, request_options: {})
      #
      # @param customer_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Customer]
      #
      # @see Orb::Models::CustomerFetchParams
      def fetch(customer_id, params = {})
        @client.request(
          method: :get,
          path: ["customers/%1$s", customer_id],
          model: Orb::Customer,
          options: params[:request_options]
        )
      end

      # This endpoint is used to fetch customer details given an `external_customer_id`
      # (see [Customer ID Aliases](/events-and-metrics/customer-aliases)).
      #
      # Note that the resource and semantics of this endpoint exactly mirror
      # [Get Customer](fetch-customer).
      #
      # @overload fetch_by_external_id(external_customer_id, request_options: {})
      #
      # @param external_customer_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Customer]
      #
      # @see Orb::Models::CustomerFetchByExternalIDParams
      def fetch_by_external_id(external_customer_id, params = {})
        @client.request(
          method: :get,
          path: ["customers/external_customer_id/%1$s", external_customer_id],
          model: Orb::Customer,
          options: params[:request_options]
        )
      end

      # Resets the customer's permanent portal URL. The existing `portal_url` stops
      # working immediately and the returned customer has a new `portal_url`.
      # Short-lived URLs created with
      # [Create portal session](create-customer-portal-session) are not affected.
      #
      # @overload reset_portal_url(customer_id, request_options: {})
      #
      # @param customer_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Customer]
      #
      # @see Orb::Models::CustomerResetPortalURLParams
      def reset_portal_url(customer_id, params = {})
        @client.request(
          method: :post,
          path: ["customers/%1$s/reset_portal_url", customer_id],
          model: Orb::Customer,
          options: params[:request_options]
        )
      end

      # Resets the customer's permanent portal URL. The existing `portal_url` stops
      # working immediately and the returned customer has a new `portal_url`.
      # Short-lived URLs created with
      # [Create portal session](create-customer-portal-session) are not affected.
      #
      # @overload reset_portal_url_by_external_id(external_customer_id, request_options: {})
      #
      # @param external_customer_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Customer]
      #
      # @see Orb::Models::CustomerResetPortalURLByExternalIDParams
      def reset_portal_url_by_external_id(external_customer_id, params = {})
        @client.request(
          method: :post,
          path: ["customers/external_customer_id/%1$s/reset_portal_url", external_customer_id],
          model: Orb::Customer,
          options: params[:request_options]
        )
      end

      # Sync Orb's payment methods for the customer with their gateway.
      #
      # This method can be called before taking an action that may cause the customer to
      # be charged, ensuring that the most up-to-date payment method is charged.
      #
      # **Note**: This functionality is currently only available for Stripe.
      #
      # @overload sync_payment_methods_from_gateway(customer_id, request_options: {})
      #
      # @param customer_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Orb::Models::CustomerSyncPaymentMethodsFromGatewayParams
      def sync_payment_methods_from_gateway(customer_id, params = {})
        @client.request(
          method: :post,
          path: ["customers/%1$s/sync_payment_methods_from_gateway", customer_id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # Sync Orb's payment methods for the customer with their gateway.
      #
      # This method can be called before taking an action that may cause the customer to
      # be charged, ensuring that the most up-to-date payment method is charged.
      #
      # **Note**: This functionality is currently only available for Stripe.
      #
      # @overload sync_payment_methods_from_gateway_by_external_customer_id(external_customer_id, request_options: {})
      #
      # @param external_customer_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Orb::Models::CustomerSyncPaymentMethodsFromGatewayByExternalCustomerIDParams
      def sync_payment_methods_from_gateway_by_external_customer_id(external_customer_id, params = {})
        @client.request(
          method: :post,
          path: [
            "customers/external_customer_id/%1$s/sync_payment_methods_from_gateway",
            external_customer_id
          ],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::CustomerUpdateByExternalIDParams} for more details.
      #
      # This endpoint is used to update customer details given an `external_customer_id`
      # (see [Customer ID Aliases](/events-and-metrics/customer-aliases)). Note that the
      # resource and semantics of this endpoint exactly mirror
      # [Update Customer](update-customer).
      #
      # @overload update_by_external_id(id, accounting_sync_configuration: nil, additional_emails: nil, auto_collection: nil, auto_issuance: nil, billing_address: nil, billing_entity_id: nil, currency: nil, default_payment_method_id: nil, email: nil, email_delivery: nil, external_customer_id: nil, hierarchy: nil, invoicing_provider_configuration: nil, metadata: nil, name: nil, payment_configuration: nil, payment_provider: nil, payment_provider_id: nil, reporting_configuration: nil, shipping_address: nil, tax_configuration: nil, tax_id: nil, tax_ids: nil, request_options: {})
      #
      # @param id [String]
      #
      # @param accounting_sync_configuration [Orb::Models::NewAccountingSyncConfiguration, nil]
      #
      # @param additional_emails [Array<String>, nil] Additional email addresses for this customer. If populated, these email addresse
      #
      # @param auto_collection [Boolean, nil] Used to determine if invoices for this customer will automatically attempt to ch
      #
      # @param auto_issuance [Boolean, nil] Used to determine if invoices for this customer will be automatically issued. If
      #
      # @param billing_address [Orb::Models::AddressInput, nil]
      #
      # @param billing_entity_id [String, nil] The Orb ID of the active billing entity to set as this customer's default entity
      #
      # @param currency [String, nil] An ISO 4217 currency string used for the customer's invoices and balance. This c
      #
      # @param default_payment_method_id [String, nil] The Orb ID of the payment method to set as this customer's default. Pass `null`
      #
      # @param email [String, nil] A valid customer email, to be used for invoicing and notifications.
      #
      # @param email_delivery [Boolean, nil]
      #
      # @param external_customer_id [String, nil] The external customer ID. This can only be set if the customer has no existing e
      #
      # @param hierarchy [Orb::Models::CustomerHierarchyConfig, nil] The hierarchical relationships for this customer.
      #
      # @param invoicing_provider_configuration [Orb::Models::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration, nil] Settings Orb passes to a third-party invoicing provider (currently Stripe Invoic
      #
      # @param metadata [Hash{Symbol=>String, nil}, nil] User-specified key/value pairs for the resource. Individual keys can be removed
      #
      # @param name [String, nil] The full name of the customer
      #
      # @param payment_configuration [Orb::Models::CustomerUpdateByExternalIDParams::PaymentConfiguration, nil] Payment configuration for the customer, applicable when using Orb Invoicing with
      #
      # @param payment_provider [Symbol, Orb::Models::CustomerUpdateByExternalIDParams::PaymentProvider, nil] This is used for creating charges or invoices in an external system via Orb. Whe
      #
      # @param payment_provider_id [String, nil] The ID of this customer in an external payments solution, such as Stripe. This i
      #
      # @param reporting_configuration [Orb::Models::NewReportingConfiguration, nil]
      #
      # @param shipping_address [Orb::Models::AddressInput, nil]
      #
      # @param tax_configuration [Orb::Models::NewAvalaraTaxConfiguration, Orb::Models::NewTaxJarConfiguration, Orb::Models::NewSphereConfiguration, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Numeral, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Anrok, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Stripe, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Taxwire, nil]
      #
      # @param tax_id [Orb::Models::CustomerTaxID, nil] Tax IDs are commonly required to be displayed on customer invoices, which are ad
      #
      # @param tax_ids [Array<Orb::Models::CustomerTaxID>, nil] Every tax ID for a customer that holds more than one, for example a federal and
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Customer]
      #
      # @see Orb::Models::CustomerUpdateByExternalIDParams
      def update_by_external_id(id, params = {})
        parsed, options = Orb::CustomerUpdateByExternalIDParams.dump_request(params)
        @client.request(
          method: :put,
          path: ["customers/external_customer_id/%1$s", id],
          body: parsed,
          model: Orb::Customer,
          options: options
        )
      end

      # @api private
      #
      # @param client [Orb::Client]
      def initialize(client:)
        @client = client
        @costs = Orb::Resources::Customers::Costs.new(client: client)
        @credits = Orb::Resources::Customers::Credits.new(client: client)
        @balance_transactions = Orb::Resources::Customers::BalanceTransactions.new(client: client)
        @payment_gateway_connections = Orb::Resources::Customers::PaymentGatewayConnections.new(client: client)
      end
    end
  end
end
