# frozen_string_literal: true

module Orb
  module Models
    # @see Orb::Resources::Customers#update_by_external_id
    class CustomerUpdateByExternalIDParams < Orb::Internal::Type::BaseModel
      extend Orb::Internal::Type::RequestParameters::Converter
      include Orb::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute accounting_sync_configuration
      #
      #   @return [Orb::Models::NewAccountingSyncConfiguration, nil]
      optional :accounting_sync_configuration, -> { Orb::NewAccountingSyncConfiguration }, nil?: true

      # @!attribute additional_emails
      #   Additional email addresses for this customer. If populated, these email
      #   addresses will be CC'd for customer communications. The total number of email
      #   addresses (including the primary email) cannot exceed 50.
      #
      #   @return [Array<String>, nil]
      optional :additional_emails, Orb::Internal::Type::ArrayOf[String], nil?: true

      # @!attribute auto_collection
      #   Used to determine if invoices for this customer will automatically attempt to
      #   charge a saved payment method, if available. This parameter defaults to `True`
      #   when a payment provider is provided on customer creation.
      #
      #   @return [Boolean, nil]
      optional :auto_collection, Orb::Internal::Type::Boolean, nil?: true

      # @!attribute auto_issuance
      #   Used to determine if invoices for this customer will be automatically issued. If
      #   true, invoices will be automatically issued. If false, invoices will require
      #   manual approval.If `null` is specified, the customer's auto issuance setting
      #   will be inherited from the account-level setting.
      #
      #   @return [Boolean, nil]
      optional :auto_issuance, Orb::Internal::Type::Boolean, nil?: true

      # @!attribute billing_address
      #
      #   @return [Orb::Models::AddressInput, nil]
      optional :billing_address, -> { Orb::AddressInput }, nil?: true

      # @!attribute billing_entity_id
      #   The Orb ID of the active billing entity to set as this customer's default
      #   entity. Pass `null` to clear it.
      #
      #   @return [String, nil]
      optional :billing_entity_id, String, nil?: true

      # @!attribute currency
      #   An ISO 4217 currency string used for the customer's invoices and balance. This
      #   can only be set if the customer does not already have a currency configured. If
      #   not set at creation or update time, it will be set at subscription creation
      #   time.
      #
      #   @return [String, nil]
      optional :currency, String, nil?: true

      # @!attribute default_payment_method_id
      #   The Orb ID of the payment method to set as this customer's default. Pass `null`
      #   to clear the customer's default payment method.
      #
      #   @return [String, nil]
      optional :default_payment_method_id, String, nil?: true

      # @!attribute email
      #   A valid customer email, to be used for invoicing and notifications.
      #
      #   @return [String, nil]
      optional :email, String, nil?: true

      # @!attribute email_delivery
      #
      #   @return [Boolean, nil]
      optional :email_delivery, Orb::Internal::Type::Boolean, nil?: true

      # @!attribute external_customer_id
      #   The external customer ID. This can only be set if the customer has no existing
      #   external customer ID. Since this action may change usage quantities for all
      #   existing subscriptions, it is disallowed if the customer has issued invoices
      #   with usage line items and subject to the same restrictions as backdated
      #   subscription creation.
      #
      #   @return [String, nil]
      optional :external_customer_id, String, nil?: true

      # @!attribute hierarchy
      #   The hierarchical relationships for this customer.
      #
      #   @return [Orb::Models::CustomerHierarchyConfig, nil]
      optional :hierarchy, -> { Orb::CustomerHierarchyConfig }, nil?: true

      # @!attribute invoicing_provider_configuration
      #   Settings Orb passes to a third-party invoicing provider (currently Stripe
      #   Invoicing) when it creates this customer's invoices there. Only used when the
      #   customer's `payment_provider` is `stripe_invoice`; it has no effect on invoices
      #   issued through Orb Invoicing. Applies to invoices synced after it's set. To
      #   limit the payment methods Orb uses when it collects payment itself, use
      #   `payment_configuration`. Replaces the customer's current invoicing provider
      #   configuration; pass `null` to clear it.
      #
      #   @return [Orb::Models::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration, nil]
      optional :invoicing_provider_configuration,
               -> { Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration },
               nil?: true

      # @!attribute metadata
      #   User-specified key/value pairs for the resource. Individual keys can be removed
      #   by setting the value to `null`, and the entire metadata mapping can be cleared
      #   by setting `metadata` to `null`.
      #
      #   @return [Hash{Symbol=>String, nil}, nil]
      optional :metadata, Orb::Internal::Type::HashOf[String, nil?: true], nil?: true

      # @!attribute name
      #   The full name of the customer
      #
      #   @return [String, nil]
      optional :name, String, nil?: true

      # @!attribute payment_configuration
      #   Payment configuration for the customer, applicable when using Orb Invoicing with
      #   a supported payment provider such as Stripe.
      #
      #   @return [Orb::Models::CustomerUpdateByExternalIDParams::PaymentConfiguration, nil]
      optional :payment_configuration,
               -> { Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration },
               nil?: true

      # @!attribute payment_provider
      #   This is used for creating charges or invoices in an external system via Orb.
      #   When not in test mode:
      #
      #   - the connection must first be configured in the Orb webapp.
      #   - if the provider is an invoicing provider (`stripe_invoice`, `quickbooks`,
      #     `bill.com`, `netsuite`), any product mappings must first be configured with
      #     the Orb team.
      #
      #   @return [Symbol, Orb::Models::CustomerUpdateByExternalIDParams::PaymentProvider, nil]
      optional :payment_provider,
               enum: -> { Orb::CustomerUpdateByExternalIDParams::PaymentProvider },
               nil?: true

      # @!attribute payment_provider_id
      #   The ID of this customer in an external payments solution, such as Stripe. This
      #   is used for creating charges or invoices in the external system via Orb.
      #
      #   @return [String, nil]
      optional :payment_provider_id, String, nil?: true

      # @!attribute reporting_configuration
      #
      #   @return [Orb::Models::NewReportingConfiguration, nil]
      optional :reporting_configuration, -> { Orb::NewReportingConfiguration }, nil?: true

      # @!attribute shipping_address
      #
      #   @return [Orb::Models::AddressInput, nil]
      optional :shipping_address, -> { Orb::AddressInput }, nil?: true

      # @!attribute tax_configuration
      #
      #   @return [Orb::Models::NewAvalaraTaxConfiguration, Orb::Models::NewTaxJarConfiguration, Orb::Models::NewSphereConfiguration, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Numeral, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Anrok, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Stripe, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Taxwire, nil]
      optional :tax_configuration,
               union: -> { Orb::CustomerUpdateByExternalIDParams::TaxConfiguration },
               nil?: true

      # @!attribute tax_id
      #   Tax IDs are commonly required to be displayed on customer invoices, which are
      #   added to the headers of invoices.
      #
      #   ### Supported Tax ID Countries and Types
      #
      #   | Country                | Type         | Description                                                                                             |
      #   | ---------------------- | ------------ | ------------------------------------------------------------------------------------------------------- |
      #   | Albania                | `al_tin`     | Albania Tax Identification Number                                                                       |
      #   | Andorra                | `ad_nrt`     | Andorran NRT Number                                                                                     |
      #   | Angola                 | `ao_tin`     | Angola Tax Identification Number                                                                        |
      #   | Argentina              | `ar_cuit`    | Argentinian Tax ID Number                                                                               |
      #   | Armenia                | `am_tin`     | Armenia Tax Identification Number                                                                       |
      #   | Aruba                  | `aw_tin`     | Aruba Tax Identification Number                                                                         |
      #   | Australia              | `au_abn`     | Australian Business Number (AU ABN)                                                                     |
      #   | Australia              | `au_arn`     | Australian Taxation Office Reference Number                                                             |
      #   | Austria                | `eu_vat`     | European VAT Number                                                                                     |
      #   | Azerbaijan             | `az_tin`     | Azerbaijan Tax Identification Number                                                                    |
      #   | Bahamas                | `bs_tin`     | Bahamas Tax Identification Number                                                                       |
      #   | Bahrain                | `bh_vat`     | Bahraini VAT Number                                                                                     |
      #   | Bangladesh             | `bd_bin`     | Bangladesh Business Identification Number                                                               |
      #   | Barbados               | `bb_tin`     | Barbados Tax Identification Number                                                                      |
      #   | Belarus                | `by_tin`     | Belarus TIN Number                                                                                      |
      #   | Belgium                | `eu_vat`     | European VAT Number                                                                                     |
      #   | Benin                  | `bj_ifu`     | Benin Tax Identification Number (Identifiant Fiscal Unique)                                             |
      #   | Bolivia                | `bo_tin`     | Bolivian Tax ID                                                                                         |
      #   | Bosnia and Herzegovina | `ba_tin`     | Bosnia and Herzegovina Tax Identification Number                                                        |
      #   | Brazil                 | `br_cnpj`    | Brazilian CNPJ Number                                                                                   |
      #   | Brazil                 | `br_cpf`     | Brazilian CPF Number                                                                                    |
      #   | Bulgaria               | `bg_uic`     | Bulgaria Unified Identification Code                                                                    |
      #   | Bulgaria               | `eu_vat`     | European VAT Number                                                                                     |
      #   | Burkina Faso           | `bf_ifu`     | Burkina Faso Tax Identification Number (Numéro d'Identifiant Fiscal Unique)                             |
      #   | Cambodia               | `kh_tin`     | Cambodia Tax Identification Number                                                                      |
      #   | Cameroon               | `cm_niu`     | Cameroon Tax Identification Number (Numéro d'Identifiant fiscal Unique)                                 |
      #   | Canada                 | `ca_bn`      | Canadian BN                                                                                             |
      #   | Canada                 | `ca_gst_hst` | Canadian GST/HST Number                                                                                 |
      #   | Canada                 | `ca_pst_bc`  | Canadian PST Number (British Columbia)                                                                  |
      #   | Canada                 | `ca_pst_mb`  | Canadian PST Number (Manitoba)                                                                          |
      #   | Canada                 | `ca_pst_sk`  | Canadian PST Number (Saskatchewan)                                                                      |
      #   | Canada                 | `ca_qst`     | Canadian QST Number (Québec)                                                                            |
      #   | Cape Verde             | `cv_nif`     | Cape Verde Tax Identification Number (Número de Identificação Fiscal)                                   |
      #   | Chile                  | `cl_tin`     | Chilean TIN                                                                                             |
      #   | China                  | `cn_tin`     | Chinese Tax ID                                                                                          |
      #   | Colombia               | `co_nit`     | Colombian NIT Number                                                                                    |
      #   | Congo-Kinshasa         | `cd_nif`     | Congo (DR) Tax Identification Number (Número de Identificação Fiscal)                                   |
      #   | Costa Rica             | `cr_tin`     | Costa Rican Tax ID                                                                                      |
      #   | Croatia                | `eu_vat`     | European VAT Number                                                                                     |
      #   | Croatia                | `hr_oib`     | Croatian Personal Identification Number (OIB)                                                           |
      #   | Cyprus                 | `eu_vat`     | European VAT Number                                                                                     |
      #   | Czech Republic         | `eu_vat`     | European VAT Number                                                                                     |
      #   | Denmark                | `eu_vat`     | European VAT Number                                                                                     |
      #   | Dominican Republic     | `do_rcn`     | Dominican RCN Number                                                                                    |
      #   | Ecuador                | `ec_ruc`     | Ecuadorian RUC Number                                                                                   |
      #   | Egypt                  | `eg_tin`     | Egyptian Tax Identification Number                                                                      |
      #   | El Salvador            | `sv_nit`     | El Salvadorian NIT Number                                                                               |
      #   | Estonia                | `eu_vat`     | European VAT Number                                                                                     |
      #   | Ethiopia               | `et_tin`     | Ethiopia Tax Identification Number                                                                      |
      #   | European Union         | `eu_oss_vat` | European One Stop Shop VAT Number for non-Union scheme                                                  |
      #   | Faroe Islands          | `fo_vat`     | Faroe Islands VAT Number                                                                                |
      #   | Finland                | `eu_vat`     | European VAT Number                                                                                     |
      #   | France                 | `eu_vat`     | European VAT Number                                                                                     |
      #   | Georgia                | `ge_vat`     | Georgian VAT                                                                                            |
      #   | Germany                | `de_stn`     | German Tax Number (Steuernummer)                                                                        |
      #   | Germany                | `eu_vat`     | European VAT Number                                                                                     |
      #   | Gibraltar              | `gi_tin`     | Gibraltar Tax Identification Number                                                                     |
      #   | Greece                 | `eu_vat`     | European VAT Number                                                                                     |
      #   | Guinea                 | `gn_nif`     | Guinea Tax Identification Number (Número de Identificação Fiscal)                                       |
      #   | Hong Kong              | `hk_br`      | Hong Kong BR Number                                                                                     |
      #   | Hungary                | `eu_vat`     | European VAT Number                                                                                     |
      #   | Hungary                | `hu_tin`     | Hungary Tax Number (adószám)                                                                            |
      #   | Iceland                | `is_vat`     | Icelandic VAT                                                                                           |
      #   | India                  | `in_gst`     | Indian GST Number                                                                                       |
      #   | Indonesia              | `id_npwp`    | Indonesian NPWP Number                                                                                  |
      #   | Ireland                | `eu_vat`     | European VAT Number                                                                                     |
      #   | Israel                 | `il_vat`     | Israel VAT                                                                                              |
      #   | Italy                  | `eu_vat`     | European VAT Number                                                                                     |
      #   | Italy                  | `it_cf`      | Italian Codice Fiscale Number                                                                           |
      #   | Japan                  | `jp_cn`      | Japanese Corporate Number (_Hōjin Bangō_)                                                               |
      #   | Japan                  | `jp_rn`      | Japanese Registered Foreign Businesses' Registration Number (_Tōroku Kokugai Jigyōsha no Tōroku Bangō_) |
      #   | Japan                  | `jp_trn`     | Japanese Tax Registration Number (_Tōroku Bangō_)                                                       |
      #   | Kazakhstan             | `kz_bin`     | Kazakhstani Business Identification Number                                                              |
      #   | Kenya                  | `ke_pin`     | Kenya Revenue Authority Personal Identification Number                                                  |
      #   | Kyrgyzstan             | `kg_tin`     | Kyrgyzstan Tax Identification Number                                                                    |
      #   | Laos                   | `la_tin`     | Laos Tax Identification Number                                                                          |
      #   | Latvia                 | `eu_vat`     | European VAT Number                                                                                     |
      #   | Liechtenstein          | `li_uid`     | Liechtensteinian UID Number                                                                             |
      #   | Liechtenstein          | `li_vat`     | Liechtenstein VAT Number                                                                                |
      #   | Lithuania              | `eu_vat`     | European VAT Number                                                                                     |
      #   | Luxembourg             | `eu_vat`     | European VAT Number                                                                                     |
      #   | Malaysia               | `my_frp`     | Malaysian FRP Number                                                                                    |
      #   | Malaysia               | `my_itn`     | Malaysian ITN                                                                                           |
      #   | Malaysia               | `my_sst`     | Malaysian SST Number                                                                                    |
      #   | Malta                  | `eu_vat`     | European VAT Number                                                                                     |
      #   | Mauritania             | `mr_nif`     | Mauritania Tax Identification Number (Número de Identificação Fiscal)                                   |
      #   | Mexico                 | `mx_rfc`     | Mexican RFC Number                                                                                      |
      #   | Moldova                | `md_vat`     | Moldova VAT Number                                                                                      |
      #   | Montenegro             | `me_pib`     | Montenegro PIB Number                                                                                   |
      #   | Morocco                | `ma_vat`     | Morocco VAT Number                                                                                      |
      #   | Nepal                  | `np_pan`     | Nepal PAN Number                                                                                        |
      #   | Netherlands            | `eu_vat`     | European VAT Number                                                                                     |
      #   | New Zealand            | `nz_gst`     | New Zealand GST Number                                                                                  |
      #   | Nigeria                | `ng_tin`     | Nigerian Tax Identification Number                                                                      |
      #   | North Macedonia        | `mk_vat`     | North Macedonia VAT Number                                                                              |
      #   | Northern Ireland       | `eu_vat`     | Northern Ireland VAT Number                                                                             |
      #   | Norway                 | `no_vat`     | Norwegian VAT Number                                                                                    |
      #   | Norway                 | `no_voec`    | Norwegian VAT on e-commerce Number                                                                      |
      #   | Oman                   | `om_vat`     | Omani VAT Number                                                                                        |
      #   | Paraguay               | `py_ruc`     | Paraguayan RUC Number                                                                                   |
      #   | Peru                   | `pe_ruc`     | Peruvian RUC Number                                                                                     |
      #   | Philippines            | `ph_tin`     | Philippines Tax Identification Number                                                                   |
      #   | Poland                 | `eu_vat`     | European VAT Number                                                                                     |
      #   | Poland                 | `pl_nip`     | Polish Tax ID Number                                                                                    |
      #   | Portugal               | `eu_vat`     | European VAT Number                                                                                     |
      #   | Romania                | `eu_vat`     | European VAT Number                                                                                     |
      #   | Romania                | `ro_tin`     | Romanian Tax ID Number                                                                                  |
      #   | Russia                 | `ru_inn`     | Russian INN                                                                                             |
      #   | Russia                 | `ru_kpp`     | Russian KPP                                                                                             |
      #   | Saudi Arabia           | `sa_vat`     | Saudi Arabia VAT                                                                                        |
      #   | Senegal                | `sn_ninea`   | Senegal NINEA Number                                                                                    |
      #   | Serbia                 | `rs_pib`     | Serbian PIB Number                                                                                      |
      #   | Singapore              | `sg_gst`     | Singaporean GST                                                                                         |
      #   | Singapore              | `sg_uen`     | Singaporean UEN                                                                                         |
      #   | Slovakia               | `eu_vat`     | European VAT Number                                                                                     |
      #   | Slovenia               | `eu_vat`     | European VAT Number                                                                                     |
      #   | Slovenia               | `si_tin`     | Slovenia Tax Number (davčna številka)                                                                   |
      #   | South Africa           | `za_vat`     | South African VAT Number                                                                                |
      #   | South Korea            | `kr_brn`     | Korean BRN                                                                                              |
      #   | Spain                  | `es_cif`     | Spanish NIF Number (previously Spanish CIF Number)                                                      |
      #   | Spain                  | `eu_vat`     | European VAT Number                                                                                     |
      #   | Sri Lanka              | `lk_vat`     | Sri Lanka VAT Number                                                                                    |
      #   | Suriname               | `sr_fin`     | Suriname FIN Number                                                                                     |
      #   | Sweden                 | `eu_vat`     | European VAT Number                                                                                     |
      #   | Switzerland            | `ch_uid`     | Switzerland UID Number                                                                                  |
      #   | Switzerland            | `ch_vat`     | Switzerland VAT Number                                                                                  |
      #   | Taiwan                 | `tw_vat`     | Taiwanese VAT                                                                                           |
      #   | Tajikistan             | `tj_tin`     | Tajikistan Tax Identification Number                                                                    |
      #   | Tanzania               | `tz_vat`     | Tanzania VAT Number                                                                                     |
      #   | Thailand               | `th_vat`     | Thai VAT                                                                                                |
      #   | Turkey                 | `tr_tin`     | Turkish Tax Identification Number                                                                       |
      #   | Uganda                 | `ug_tin`     | Uganda Tax Identification Number                                                                        |
      #   | Ukraine                | `ua_vat`     | Ukrainian VAT                                                                                           |
      #   | United Arab Emirates   | `ae_trn`     | United Arab Emirates TRN                                                                                |
      #   | United Kingdom         | `gb_vat`     | United Kingdom VAT Number                                                                               |
      #   | United States          | `us_ein`     | United States EIN                                                                                       |
      #   | Uruguay                | `uy_ruc`     | Uruguayan RUC Number                                                                                    |
      #   | Uzbekistan             | `uz_tin`     | Uzbekistan TIN Number                                                                                   |
      #   | Uzbekistan             | `uz_vat`     | Uzbekistan VAT Number                                                                                   |
      #   | Venezuela              | `ve_rif`     | Venezuelan RIF Number                                                                                   |
      #   | Vietnam                | `vn_tin`     | Vietnamese Tax ID Number                                                                                |
      #   | Zambia                 | `zm_tin`     | Zambia Tax Identification Number                                                                        |
      #   | Zimbabwe               | `zw_tin`     | Zimbabwe Tax Identification Number                                                                      |
      #
      #   @return [Orb::Models::CustomerTaxID, nil]
      optional :tax_id, -> { Orb::CustomerTaxID }, nil?: true

      # @!attribute tax_ids
      #   Every tax ID for a customer that holds more than one, for example a federal and
      #   a provincial registration. Replaces all of the customer's tax IDs when sent;
      #   can't be sent with `tax_id`.
      #
      #   @return [Array<Orb::Models::CustomerTaxID>, nil]
      optional :tax_ids, -> { Orb::Internal::Type::ArrayOf[Orb::CustomerTaxID] }, nil?: true

      # @!method initialize(id:, accounting_sync_configuration: nil, additional_emails: nil, auto_collection: nil, auto_issuance: nil, billing_address: nil, billing_entity_id: nil, currency: nil, default_payment_method_id: nil, email: nil, email_delivery: nil, external_customer_id: nil, hierarchy: nil, invoicing_provider_configuration: nil, metadata: nil, name: nil, payment_configuration: nil, payment_provider: nil, payment_provider_id: nil, reporting_configuration: nil, shipping_address: nil, tax_configuration: nil, tax_id: nil, tax_ids: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Orb::Models::CustomerUpdateByExternalIDParams} for more details.
      #
      #   @param id [String]
      #
      #   @param accounting_sync_configuration [Orb::Models::NewAccountingSyncConfiguration, nil]
      #
      #   @param additional_emails [Array<String>, nil] Additional email addresses for this customer. If populated, these email addresse
      #
      #   @param auto_collection [Boolean, nil] Used to determine if invoices for this customer will automatically attempt to ch
      #
      #   @param auto_issuance [Boolean, nil] Used to determine if invoices for this customer will be automatically issued. If
      #
      #   @param billing_address [Orb::Models::AddressInput, nil]
      #
      #   @param billing_entity_id [String, nil] The Orb ID of the active billing entity to set as this customer's default entity
      #
      #   @param currency [String, nil] An ISO 4217 currency string used for the customer's invoices and balance. This c
      #
      #   @param default_payment_method_id [String, nil] The Orb ID of the payment method to set as this customer's default. Pass `null`
      #
      #   @param email [String, nil] A valid customer email, to be used for invoicing and notifications.
      #
      #   @param email_delivery [Boolean, nil]
      #
      #   @param external_customer_id [String, nil] The external customer ID. This can only be set if the customer has no existing e
      #
      #   @param hierarchy [Orb::Models::CustomerHierarchyConfig, nil] The hierarchical relationships for this customer.
      #
      #   @param invoicing_provider_configuration [Orb::Models::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration, nil] Settings Orb passes to a third-party invoicing provider (currently Stripe Invoic
      #
      #   @param metadata [Hash{Symbol=>String, nil}, nil] User-specified key/value pairs for the resource. Individual keys can be removed
      #
      #   @param name [String, nil] The full name of the customer
      #
      #   @param payment_configuration [Orb::Models::CustomerUpdateByExternalIDParams::PaymentConfiguration, nil] Payment configuration for the customer, applicable when using Orb Invoicing with
      #
      #   @param payment_provider [Symbol, Orb::Models::CustomerUpdateByExternalIDParams::PaymentProvider, nil] This is used for creating charges or invoices in an external system via Orb. Whe
      #
      #   @param payment_provider_id [String, nil] The ID of this customer in an external payments solution, such as Stripe. This i
      #
      #   @param reporting_configuration [Orb::Models::NewReportingConfiguration, nil]
      #
      #   @param shipping_address [Orb::Models::AddressInput, nil]
      #
      #   @param tax_configuration [Orb::Models::NewAvalaraTaxConfiguration, Orb::Models::NewTaxJarConfiguration, Orb::Models::NewSphereConfiguration, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Numeral, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Anrok, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Stripe, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Taxwire, nil]
      #
      #   @param tax_id [Orb::Models::CustomerTaxID, nil] Tax IDs are commonly required to be displayed on customer invoices, which are ad
      #
      #   @param tax_ids [Array<Orb::Models::CustomerTaxID>, nil] Every tax ID for a customer that holds more than one, for example a federal and
      #
      #   @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}]

      class InvoicingProviderConfiguration < Orb::Internal::Type::BaseModel
        # @!attribute invoicing_providers
        #   Settings for each third-party invoicing provider. Each provider can appear at
        #   most once.
        #
        #   @return [Array<Orb::Models::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider>, nil]
        optional :invoicing_providers,
                 -> { Orb::Internal::Type::ArrayOf[Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider] }

        # @!method initialize(invoicing_providers: nil)
        #   Some parameter documentations has been truncated, see
        #   {Orb::Models::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration}
        #   for more details.
        #
        #   Settings Orb passes to a third-party invoicing provider (currently Stripe
        #   Invoicing) when it creates this customer's invoices there. Only used when the
        #   customer's `payment_provider` is `stripe_invoice`; it has no effect on invoices
        #   issued through Orb Invoicing. Applies to invoices synced after it's set. To
        #   limit the payment methods Orb uses when it collects payment itself, use
        #   `payment_configuration`. Replaces the customer's current invoicing provider
        #   configuration; pass `null` to clear it.
        #
        #   @param invoicing_providers [Array<Orb::Models::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider>] Settings for each third-party invoicing provider. Each provider can appear at mo

        class InvoicingProvider < Orb::Internal::Type::BaseModel
          # @!attribute provider_type
          #   The third-party invoicing provider these settings are for. `stripe` is Stripe
          #   Invoicing.
          #
          #   @return [Symbol, Orb::Models::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::ProviderType]
          required :provider_type,
                   enum: -> { Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::ProviderType }

          # @!attribute custom_fields
          #   Up to 4 name-value pairs shown on the Stripe invoice. When unset, Stripe adds
          #   the Stripe customer's default custom fields; an empty list sends none.
          #
          #   @return [Array<Orb::Models::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::CustomField>, nil]
          optional :custom_fields,
                   -> {
                     Orb::Internal::Type::ArrayOf[Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::CustomField]
                   },
                   nil?: true

          # @!attribute footer
          #   Footer text shown on the Stripe invoice.
          #
          #   @return [String, nil]
          optional :footer, String, nil?: true

          # @!attribute payment_method_types
          #   Stripe payment method types offered on the invoice, sent as
          #   `payment_settings.payment_method_types`. Not sent when Stripe charges the
          #   invoice automatically.
          #
          #   @return [Array<String>, nil]
          optional :payment_method_types, Orb::Internal::Type::ArrayOf[String], nil?: true

          # @!attribute rendering_template
          #   ID of the Stripe invoice rendering template to use, sent as
          #   `rendering.template`.
          #
          #   @return [String, nil]
          optional :rendering_template, String, nil?: true

          # @!method initialize(provider_type:, custom_fields: nil, footer: nil, payment_method_types: nil, rendering_template: nil)
          #   Some parameter documentations has been truncated, see
          #   {Orb::Models::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider}
          #   for more details.
          #
          #   Settings for one third-party invoicing provider. A setting left null isn't sent,
          #   so the provider's own default applies.
          #
          #   @param provider_type [Symbol, Orb::Models::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::ProviderType] The third-party invoicing provider these settings are for. `stripe` is Stripe In
          #
          #   @param custom_fields [Array<Orb::Models::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::CustomField>, nil] Up to 4 name-value pairs shown on the Stripe invoice. When unset, Stripe adds th
          #
          #   @param footer [String, nil] Footer text shown on the Stripe invoice.
          #
          #   @param payment_method_types [Array<String>, nil] Stripe payment method types offered on the invoice, sent as `payment_settings.pa
          #
          #   @param rendering_template [String, nil] ID of the Stripe invoice rendering template to use, sent as `rendering.template`

          # The third-party invoicing provider these settings are for. `stripe` is Stripe
          # Invoicing.
          #
          # @see Orb::Models::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider#provider_type
          module ProviderType
            extend Orb::Internal::Type::Enum

            STRIPE = :stripe

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          class CustomField < Orb::Internal::Type::BaseModel
            # @!attribute name
            #   The custom field's label, up to 40 characters.
            #
            #   @return [String]
            required :name, String

            # @!attribute value
            #   The custom field's value, up to 140 characters.
            #
            #   @return [String]
            required :value, String

            # @!method initialize(name:, value:)
            #   @param name [String] The custom field's label, up to 40 characters.
            #
            #   @param value [String] The custom field's value, up to 140 characters.
          end
        end
      end

      class PaymentConfiguration < Orb::Internal::Type::BaseModel
        # @!attribute payment_providers
        #   Provider-specific payment configuration.
        #
        #   @return [Array<Orb::Models::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider>, nil]
        optional :payment_providers,
                 -> { Orb::Internal::Type::ArrayOf[Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider] }

        # @!method initialize(payment_providers: nil)
        #   Payment configuration for the customer, applicable when using Orb Invoicing with
        #   a supported payment provider such as Stripe.
        #
        #   @param payment_providers [Array<Orb::Models::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider>] Provider-specific payment configuration.

        class PaymentProvider < Orb::Internal::Type::BaseModel
          # @!attribute provider_type
          #   The payment provider to configure.
          #
          #   @return [Symbol, Orb::Models::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider::ProviderType]
          required :provider_type,
                   enum: -> { Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider::ProviderType }

          # @!attribute default_shared_payment_token
          #   The ID of a shared payment token granted by an agent to use as the default
          #   payment instrument for this customer. When set, auto-collection will use this
          #   token instead of the customer's default payment method.
          #
          #   @return [String, nil]
          optional :default_shared_payment_token, String, nil?: true

          # @!attribute excluded_payment_method_types
          #   List of Stripe payment method types to exclude for this customer. Excluded
          #   payment methods will not be available for the customer to select during payment,
          #   and will not be used for auto-collection. If a customer's default payment method
          #   becomes excluded, Orb will attempt to use the next available compatible payment
          #   method for auto-collection.
          #
          #   @return [Array<String>, nil]
          optional :excluded_payment_method_types, Orb::Internal::Type::ArrayOf[String]

          # @!method initialize(provider_type:, default_shared_payment_token: nil, excluded_payment_method_types: nil)
          #   Some parameter documentations has been truncated, see
          #   {Orb::Models::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider}
          #   for more details.
          #
          #   @param provider_type [Symbol, Orb::Models::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider::ProviderType] The payment provider to configure.
          #
          #   @param default_shared_payment_token [String, nil] The ID of a shared payment token granted by an agent to use as the default payme
          #
          #   @param excluded_payment_method_types [Array<String>] List of Stripe payment method types to exclude for this customer. Excluded payme

          # The payment provider to configure.
          #
          # @see Orb::Models::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider#provider_type
          module ProviderType
            extend Orb::Internal::Type::Enum

            STRIPE = :stripe

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end

      # This is used for creating charges or invoices in an external system via Orb.
      # When not in test mode:
      #
      # - the connection must first be configured in the Orb webapp.
      # - if the provider is an invoicing provider (`stripe_invoice`, `quickbooks`,
      #   `bill.com`, `netsuite`), any product mappings must first be configured with
      #   the Orb team.
      module PaymentProvider
        extend Orb::Internal::Type::Enum

        QUICKBOOKS = :quickbooks
        BILL_COM = :"bill.com"
        STRIPE_CHARGE = :stripe_charge
        STRIPE_INVOICE = :stripe_invoice
        NETSUITE = :netsuite
        ADYEN = :adyen

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      module TaxConfiguration
        extend Orb::Internal::Type::Union

        discriminator :tax_provider

        variant :avalara, -> { Orb::NewAvalaraTaxConfiguration }

        variant :taxjar, -> { Orb::NewTaxJarConfiguration }

        variant :sphere, -> { Orb::NewSphereConfiguration }

        variant :numeral, -> { Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Numeral }

        variant :anrok, -> { Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Anrok }

        variant :stripe, -> { Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Stripe }

        variant :taxwire, -> { Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Taxwire }

        class Numeral < Orb::Internal::Type::BaseModel
          # @!attribute tax_exempt
          #
          #   @return [Boolean]
          required :tax_exempt, Orb::Internal::Type::Boolean

          # @!attribute tax_provider
          #
          #   @return [Symbol, :numeral]
          required :tax_provider, const: :numeral

          # @!attribute automatic_tax_enabled
          #   Whether to automatically calculate tax for this customer. When null, inherits
          #   from account-level setting. When true or false, overrides the account setting.
          #
          #   @return [Boolean, nil]
          optional :automatic_tax_enabled, Orb::Internal::Type::Boolean, nil?: true

          # @!method initialize(tax_exempt:, automatic_tax_enabled: nil, tax_provider: :numeral)
          #   Some parameter documentations has been truncated, see
          #   {Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Numeral} for
          #   more details.
          #
          #   @param tax_exempt [Boolean]
          #
          #   @param automatic_tax_enabled [Boolean, nil] Whether to automatically calculate tax for this customer. When null, inherits fr
          #
          #   @param tax_provider [Symbol, :numeral]
        end

        class Anrok < Orb::Internal::Type::BaseModel
          # @!attribute tax_exempt
          #
          #   @return [Boolean]
          required :tax_exempt, Orb::Internal::Type::Boolean

          # @!attribute tax_provider
          #
          #   @return [Symbol, :anrok]
          required :tax_provider, const: :anrok

          # @!attribute automatic_tax_enabled
          #   Whether to automatically calculate tax for this customer. When null, inherits
          #   from account-level setting. When true or false, overrides the account setting.
          #
          #   @return [Boolean, nil]
          optional :automatic_tax_enabled, Orb::Internal::Type::Boolean, nil?: true

          # @!method initialize(tax_exempt:, automatic_tax_enabled: nil, tax_provider: :anrok)
          #   Some parameter documentations has been truncated, see
          #   {Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Anrok} for
          #   more details.
          #
          #   @param tax_exempt [Boolean]
          #
          #   @param automatic_tax_enabled [Boolean, nil] Whether to automatically calculate tax for this customer. When null, inherits fr
          #
          #   @param tax_provider [Symbol, :anrok]
        end

        class Stripe < Orb::Internal::Type::BaseModel
          # @!attribute tax_exempt
          #
          #   @return [Boolean]
          required :tax_exempt, Orb::Internal::Type::Boolean

          # @!attribute tax_provider
          #
          #   @return [Symbol, :stripe]
          required :tax_provider, const: :stripe

          # @!attribute automatic_tax_enabled
          #   Whether to automatically calculate tax for this customer. When null, inherits
          #   from account-level setting. When true or false, overrides the account setting.
          #
          #   @return [Boolean, nil]
          optional :automatic_tax_enabled, Orb::Internal::Type::Boolean, nil?: true

          # @!method initialize(tax_exempt:, automatic_tax_enabled: nil, tax_provider: :stripe)
          #   Some parameter documentations has been truncated, see
          #   {Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Stripe} for
          #   more details.
          #
          #   @param tax_exempt [Boolean]
          #
          #   @param automatic_tax_enabled [Boolean, nil] Whether to automatically calculate tax for this customer. When null, inherits fr
          #
          #   @param tax_provider [Symbol, :stripe]
        end

        class Taxwire < Orb::Internal::Type::BaseModel
          # @!attribute tax_exempt
          #
          #   @return [Boolean]
          required :tax_exempt, Orb::Internal::Type::Boolean

          # @!attribute tax_provider
          #
          #   @return [Symbol, :taxwire]
          required :tax_provider, const: :taxwire

          # @!attribute automatic_tax_enabled
          #   Whether to automatically calculate tax for this customer. When null, inherits
          #   from account-level setting. When true or false, overrides the account setting.
          #
          #   @return [Boolean, nil]
          optional :automatic_tax_enabled, Orb::Internal::Type::Boolean, nil?: true

          # @!method initialize(tax_exempt:, automatic_tax_enabled: nil, tax_provider: :taxwire)
          #   Some parameter documentations has been truncated, see
          #   {Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Taxwire} for
          #   more details.
          #
          #   @param tax_exempt [Boolean]
          #
          #   @param automatic_tax_enabled [Boolean, nil] Whether to automatically calculate tax for this customer. When null, inherits fr
          #
          #   @param tax_provider [Symbol, :taxwire]
        end

        # @!method self.variants
        #   @return [Array(Orb::Models::NewAvalaraTaxConfiguration, Orb::Models::NewTaxJarConfiguration, Orb::Models::NewSphereConfiguration, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Numeral, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Anrok, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Stripe, Orb::Models::CustomerUpdateByExternalIDParams::TaxConfiguration::Taxwire)]
      end
    end
  end
end
