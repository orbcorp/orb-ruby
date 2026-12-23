# typed: strong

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
      sig { returns(Orb::Resources::Customers::Costs) }
      attr_reader :costs

      # The [Credit Ledger Entry resource](/product-catalog/prepurchase) models prepaid
      # credits within Orb.
      sig { returns(Orb::Resources::Customers::Credits) }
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
      sig { returns(Orb::Resources::Customers::BalanceTransactions) }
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
      sig { returns(Orb::Resources::Customers::PaymentGatewayConnections) }
      attr_reader :payment_gateway_connections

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
      sig do
        params(
          email: String,
          name: String,
          accounting_sync_configuration:
            T.nilable(Orb::NewAccountingSyncConfiguration::OrHash),
          additional_emails: T.nilable(T::Array[String]),
          auto_collection: T.nilable(T::Boolean),
          auto_issuance: T.nilable(T::Boolean),
          billing_address: T.nilable(Orb::AddressInput::OrHash),
          billing_entity_id: T.nilable(String),
          currency: T.nilable(String),
          email_delivery: T.nilable(T::Boolean),
          external_customer_id: T.nilable(String),
          hierarchy: T.nilable(Orb::CustomerHierarchyConfig::OrHash),
          invoicing_provider_configuration:
            T.nilable(
              Orb::CustomerCreateParams::InvoicingProviderConfiguration::OrHash
            ),
          metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
          payment_configuration:
            T.nilable(Orb::CustomerCreateParams::PaymentConfiguration::OrHash),
          payment_provider:
            T.nilable(Orb::CustomerCreateParams::PaymentProvider::OrSymbol),
          payment_provider_id: T.nilable(String),
          reporting_configuration:
            T.nilable(Orb::NewReportingConfiguration::OrHash),
          shipping_address: T.nilable(Orb::AddressInput::OrHash),
          tax_configuration:
            T.nilable(
              T.any(
                Orb::NewAvalaraTaxConfiguration::OrHash,
                Orb::NewTaxJarConfiguration::OrHash,
                Orb::NewSphereConfiguration::OrHash,
                Orb::CustomerCreateParams::TaxConfiguration::Numeral::OrHash,
                Orb::CustomerCreateParams::TaxConfiguration::Anrok::OrHash,
                Orb::CustomerCreateParams::TaxConfiguration::Stripe::OrHash,
                Orb::CustomerCreateParams::TaxConfiguration::Taxwire::OrHash
              )
            ),
          tax_id: T.nilable(Orb::CustomerTaxID::OrHash),
          tax_ids: T.nilable(T::Array[Orb::CustomerTaxID::OrHash]),
          timezone: T.nilable(String),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Customer)
      end
      def create(
        # A valid customer email, to be used for notifications. When Orb triggers payment
        # through a payment gateway, this email will be used for any automatically issued
        # receipts.
        email:,
        # The full name of the customer
        name:,
        accounting_sync_configuration: nil,
        # Additional email addresses for this customer. If populated, these email
        # addresses will be CC'd for customer communications. The total number of email
        # addresses (including the primary email) cannot exceed 50.
        additional_emails: nil,
        # Used to determine if invoices for this customer will automatically attempt to
        # charge a saved payment method, if available. This parameter defaults to `True`
        # when a payment provider is provided on customer creation.
        auto_collection: nil,
        # Used to determine if invoices for this customer will be automatically issued. If
        # true, invoices will be automatically issued. If false, invoices will require
        # manual approval. If `null` is specified, the customer's auto issuance setting
        # will be inherited from the account-level setting.
        auto_issuance: nil,
        billing_address: nil,
        # The Orb ID of the active billing entity to set as this customer's default
        # entity.
        billing_entity_id: nil,
        # An ISO 4217 currency string used for the customer's invoices and balance. If not
        # set at creation time, will be set at subscription creation time.
        currency: nil,
        email_delivery: nil,
        # An optional user-defined ID for this customer resource, used throughout the
        # system as an alias for this Customer. Use this field to identify a customer by
        # an existing identifier in your system.
        external_customer_id: nil,
        # The hierarchical relationships for this customer.
        hierarchy: nil,
        # Settings Orb passes to a third-party invoicing provider (currently Stripe
        # Invoicing) when it creates this customer's invoices there. Only used when the
        # customer's `payment_provider` is `stripe_invoice`; it has no effect on invoices
        # issued through Orb Invoicing. Applies to invoices synced after it's set. To
        # limit the payment methods Orb uses when it collects payment itself, use
        # `payment_configuration`.
        invoicing_provider_configuration: nil,
        # User-specified key/value pairs for the resource. Individual keys can be removed
        # by setting the value to `null`, and the entire metadata mapping can be cleared
        # by setting `metadata` to `null`.
        metadata: nil,
        # Payment configuration for the customer, applicable when using Orb Invoicing with
        # a supported payment provider such as Stripe.
        payment_configuration: nil,
        # This is used for creating charges or invoices in an external system via Orb.
        # When not in test mode, the connection must first be configured in the Orb
        # webapp.
        payment_provider: nil,
        # The ID of this customer in an external payments solution, such as Stripe. This
        # is used for creating charges or invoices in the external system via Orb.
        payment_provider_id: nil,
        reporting_configuration: nil,
        shipping_address: nil,
        tax_configuration: nil,
        # Tax IDs are commonly required to be displayed on customer invoices, which are
        # added to the headers of invoices.
        #
        # ### Supported Tax ID Countries and Types
        #
        # | Country                | Type         | Description                                                                                             |
        # | ---------------------- | ------------ | ------------------------------------------------------------------------------------------------------- |
        # | Albania                | `al_tin`     | Albania Tax Identification Number                                                                       |
        # | Andorra                | `ad_nrt`     | Andorran NRT Number                                                                                     |
        # | Angola                 | `ao_tin`     | Angola Tax Identification Number                                                                        |
        # | Argentina              | `ar_cuit`    | Argentinian Tax ID Number                                                                               |
        # | Armenia                | `am_tin`     | Armenia Tax Identification Number                                                                       |
        # | Aruba                  | `aw_tin`     | Aruba Tax Identification Number                                                                         |
        # | Australia              | `au_abn`     | Australian Business Number (AU ABN)                                                                     |
        # | Australia              | `au_arn`     | Australian Taxation Office Reference Number                                                             |
        # | Austria                | `eu_vat`     | European VAT Number                                                                                     |
        # | Azerbaijan             | `az_tin`     | Azerbaijan Tax Identification Number                                                                    |
        # | Bahamas                | `bs_tin`     | Bahamas Tax Identification Number                                                                       |
        # | Bahrain                | `bh_vat`     | Bahraini VAT Number                                                                                     |
        # | Bangladesh             | `bd_bin`     | Bangladesh Business Identification Number                                                               |
        # | Barbados               | `bb_tin`     | Barbados Tax Identification Number                                                                      |
        # | Belarus                | `by_tin`     | Belarus TIN Number                                                                                      |
        # | Belgium                | `eu_vat`     | European VAT Number                                                                                     |
        # | Benin                  | `bj_ifu`     | Benin Tax Identification Number (Identifiant Fiscal Unique)                                             |
        # | Bolivia                | `bo_tin`     | Bolivian Tax ID                                                                                         |
        # | Bosnia and Herzegovina | `ba_tin`     | Bosnia and Herzegovina Tax Identification Number                                                        |
        # | Brazil                 | `br_cnpj`    | Brazilian CNPJ Number                                                                                   |
        # | Brazil                 | `br_cpf`     | Brazilian CPF Number                                                                                    |
        # | Bulgaria               | `bg_uic`     | Bulgaria Unified Identification Code                                                                    |
        # | Bulgaria               | `eu_vat`     | European VAT Number                                                                                     |
        # | Burkina Faso           | `bf_ifu`     | Burkina Faso Tax Identification Number (Numéro d'Identifiant Fiscal Unique)                             |
        # | Cambodia               | `kh_tin`     | Cambodia Tax Identification Number                                                                      |
        # | Cameroon               | `cm_niu`     | Cameroon Tax Identification Number (Numéro d'Identifiant fiscal Unique)                                 |
        # | Canada                 | `ca_bn`      | Canadian BN                                                                                             |
        # | Canada                 | `ca_gst_hst` | Canadian GST/HST Number                                                                                 |
        # | Canada                 | `ca_pst_bc`  | Canadian PST Number (British Columbia)                                                                  |
        # | Canada                 | `ca_pst_mb`  | Canadian PST Number (Manitoba)                                                                          |
        # | Canada                 | `ca_pst_sk`  | Canadian PST Number (Saskatchewan)                                                                      |
        # | Canada                 | `ca_qst`     | Canadian QST Number (Québec)                                                                            |
        # | Cape Verde             | `cv_nif`     | Cape Verde Tax Identification Number (Número de Identificação Fiscal)                                   |
        # | Chile                  | `cl_tin`     | Chilean TIN                                                                                             |
        # | China                  | `cn_tin`     | Chinese Tax ID                                                                                          |
        # | Colombia               | `co_nit`     | Colombian NIT Number                                                                                    |
        # | Congo-Kinshasa         | `cd_nif`     | Congo (DR) Tax Identification Number (Número de Identificação Fiscal)                                   |
        # | Costa Rica             | `cr_tin`     | Costa Rican Tax ID                                                                                      |
        # | Croatia                | `eu_vat`     | European VAT Number                                                                                     |
        # | Croatia                | `hr_oib`     | Croatian Personal Identification Number (OIB)                                                           |
        # | Cyprus                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Czech Republic         | `eu_vat`     | European VAT Number                                                                                     |
        # | Denmark                | `eu_vat`     | European VAT Number                                                                                     |
        # | Dominican Republic     | `do_rcn`     | Dominican RCN Number                                                                                    |
        # | Ecuador                | `ec_ruc`     | Ecuadorian RUC Number                                                                                   |
        # | Egypt                  | `eg_tin`     | Egyptian Tax Identification Number                                                                      |
        # | El Salvador            | `sv_nit`     | El Salvadorian NIT Number                                                                               |
        # | Estonia                | `eu_vat`     | European VAT Number                                                                                     |
        # | Ethiopia               | `et_tin`     | Ethiopia Tax Identification Number                                                                      |
        # | European Union         | `eu_oss_vat` | European One Stop Shop VAT Number for non-Union scheme                                                  |
        # | Faroe Islands          | `fo_vat`     | Faroe Islands VAT Number                                                                                |
        # | Finland                | `eu_vat`     | European VAT Number                                                                                     |
        # | France                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Georgia                | `ge_vat`     | Georgian VAT                                                                                            |
        # | Germany                | `de_stn`     | German Tax Number (Steuernummer)                                                                        |
        # | Germany                | `eu_vat`     | European VAT Number                                                                                     |
        # | Gibraltar              | `gi_tin`     | Gibraltar Tax Identification Number                                                                     |
        # | Greece                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Guinea                 | `gn_nif`     | Guinea Tax Identification Number (Número de Identificação Fiscal)                                       |
        # | Hong Kong              | `hk_br`      | Hong Kong BR Number                                                                                     |
        # | Hungary                | `eu_vat`     | European VAT Number                                                                                     |
        # | Hungary                | `hu_tin`     | Hungary Tax Number (adószám)                                                                            |
        # | Iceland                | `is_vat`     | Icelandic VAT                                                                                           |
        # | India                  | `in_gst`     | Indian GST Number                                                                                       |
        # | Indonesia              | `id_npwp`    | Indonesian NPWP Number                                                                                  |
        # | Ireland                | `eu_vat`     | European VAT Number                                                                                     |
        # | Israel                 | `il_vat`     | Israel VAT                                                                                              |
        # | Italy                  | `eu_vat`     | European VAT Number                                                                                     |
        # | Italy                  | `it_cf`      | Italian Codice Fiscale Number                                                                           |
        # | Japan                  | `jp_cn`      | Japanese Corporate Number (_Hōjin Bangō_)                                                               |
        # | Japan                  | `jp_rn`      | Japanese Registered Foreign Businesses' Registration Number (_Tōroku Kokugai Jigyōsha no Tōroku Bangō_) |
        # | Japan                  | `jp_trn`     | Japanese Tax Registration Number (_Tōroku Bangō_)                                                       |
        # | Kazakhstan             | `kz_bin`     | Kazakhstani Business Identification Number                                                              |
        # | Kenya                  | `ke_pin`     | Kenya Revenue Authority Personal Identification Number                                                  |
        # | Kyrgyzstan             | `kg_tin`     | Kyrgyzstan Tax Identification Number                                                                    |
        # | Laos                   | `la_tin`     | Laos Tax Identification Number                                                                          |
        # | Latvia                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Liechtenstein          | `li_uid`     | Liechtensteinian UID Number                                                                             |
        # | Liechtenstein          | `li_vat`     | Liechtenstein VAT Number                                                                                |
        # | Lithuania              | `eu_vat`     | European VAT Number                                                                                     |
        # | Luxembourg             | `eu_vat`     | European VAT Number                                                                                     |
        # | Malaysia               | `my_frp`     | Malaysian FRP Number                                                                                    |
        # | Malaysia               | `my_itn`     | Malaysian ITN                                                                                           |
        # | Malaysia               | `my_sst`     | Malaysian SST Number                                                                                    |
        # | Malta                  | `eu_vat`     | European VAT Number                                                                                     |
        # | Mauritania             | `mr_nif`     | Mauritania Tax Identification Number (Número de Identificação Fiscal)                                   |
        # | Mexico                 | `mx_rfc`     | Mexican RFC Number                                                                                      |
        # | Moldova                | `md_vat`     | Moldova VAT Number                                                                                      |
        # | Montenegro             | `me_pib`     | Montenegro PIB Number                                                                                   |
        # | Morocco                | `ma_vat`     | Morocco VAT Number                                                                                      |
        # | Nepal                  | `np_pan`     | Nepal PAN Number                                                                                        |
        # | Netherlands            | `eu_vat`     | European VAT Number                                                                                     |
        # | New Zealand            | `nz_gst`     | New Zealand GST Number                                                                                  |
        # | Nigeria                | `ng_tin`     | Nigerian Tax Identification Number                                                                      |
        # | North Macedonia        | `mk_vat`     | North Macedonia VAT Number                                                                              |
        # | Northern Ireland       | `eu_vat`     | Northern Ireland VAT Number                                                                             |
        # | Norway                 | `no_vat`     | Norwegian VAT Number                                                                                    |
        # | Norway                 | `no_voec`    | Norwegian VAT on e-commerce Number                                                                      |
        # | Oman                   | `om_vat`     | Omani VAT Number                                                                                        |
        # | Paraguay               | `py_ruc`     | Paraguayan RUC Number                                                                                   |
        # | Peru                   | `pe_ruc`     | Peruvian RUC Number                                                                                     |
        # | Philippines            | `ph_tin`     | Philippines Tax Identification Number                                                                   |
        # | Poland                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Poland                 | `pl_nip`     | Polish Tax ID Number                                                                                    |
        # | Portugal               | `eu_vat`     | European VAT Number                                                                                     |
        # | Romania                | `eu_vat`     | European VAT Number                                                                                     |
        # | Romania                | `ro_tin`     | Romanian Tax ID Number                                                                                  |
        # | Russia                 | `ru_inn`     | Russian INN                                                                                             |
        # | Russia                 | `ru_kpp`     | Russian KPP                                                                                             |
        # | Saudi Arabia           | `sa_vat`     | Saudi Arabia VAT                                                                                        |
        # | Senegal                | `sn_ninea`   | Senegal NINEA Number                                                                                    |
        # | Serbia                 | `rs_pib`     | Serbian PIB Number                                                                                      |
        # | Singapore              | `sg_gst`     | Singaporean GST                                                                                         |
        # | Singapore              | `sg_uen`     | Singaporean UEN                                                                                         |
        # | Slovakia               | `eu_vat`     | European VAT Number                                                                                     |
        # | Slovenia               | `eu_vat`     | European VAT Number                                                                                     |
        # | Slovenia               | `si_tin`     | Slovenia Tax Number (davčna številka)                                                                   |
        # | South Africa           | `za_vat`     | South African VAT Number                                                                                |
        # | South Korea            | `kr_brn`     | Korean BRN                                                                                              |
        # | Spain                  | `es_cif`     | Spanish NIF Number (previously Spanish CIF Number)                                                      |
        # | Spain                  | `eu_vat`     | European VAT Number                                                                                     |
        # | Sri Lanka              | `lk_vat`     | Sri Lanka VAT Number                                                                                    |
        # | Suriname               | `sr_fin`     | Suriname FIN Number                                                                                     |
        # | Sweden                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Switzerland            | `ch_uid`     | Switzerland UID Number                                                                                  |
        # | Switzerland            | `ch_vat`     | Switzerland VAT Number                                                                                  |
        # | Taiwan                 | `tw_vat`     | Taiwanese VAT                                                                                           |
        # | Tajikistan             | `tj_tin`     | Tajikistan Tax Identification Number                                                                    |
        # | Tanzania               | `tz_vat`     | Tanzania VAT Number                                                                                     |
        # | Thailand               | `th_vat`     | Thai VAT                                                                                                |
        # | Turkey                 | `tr_tin`     | Turkish Tax Identification Number                                                                       |
        # | Uganda                 | `ug_tin`     | Uganda Tax Identification Number                                                                        |
        # | Ukraine                | `ua_vat`     | Ukrainian VAT                                                                                           |
        # | United Arab Emirates   | `ae_trn`     | United Arab Emirates TRN                                                                                |
        # | United Kingdom         | `gb_vat`     | United Kingdom VAT Number                                                                               |
        # | United States          | `us_ein`     | United States EIN                                                                                       |
        # | Uruguay                | `uy_ruc`     | Uruguayan RUC Number                                                                                    |
        # | Uzbekistan             | `uz_tin`     | Uzbekistan TIN Number                                                                                   |
        # | Uzbekistan             | `uz_vat`     | Uzbekistan VAT Number                                                                                   |
        # | Venezuela              | `ve_rif`     | Venezuelan RIF Number                                                                                   |
        # | Vietnam                | `vn_tin`     | Vietnamese Tax ID Number                                                                                |
        # | Zambia                 | `zm_tin`     | Zambia Tax Identification Number                                                                        |
        # | Zimbabwe               | `zw_tin`     | Zimbabwe Tax Identification Number                                                                      |
        tax_id: nil,
        # Every tax ID for a customer that holds more than one, for example a federal and
        # a provincial registration. Replaces all of the customer's tax IDs when sent;
        # can't be sent with `tax_id`.
        tax_ids: nil,
        # A timezone identifier from the IANA timezone database, such as
        # `"America/Los_Angeles"`. This defaults to your account's timezone if not set.
        # This cannot be changed after customer creation.
        timezone: nil,
        request_options: {}
      )
      end

      # This endpoint can be used to update the `payment_provider`,
      # `payment_provider_id`, `name`, `email`, `email_delivery`, `tax_id`,
      # `auto_collection`, `metadata`, `shipping_address`, `billing_address`,
      # `additional_emails`, and `currency` of an existing customer. `currency` can only
      # be set if it has not already been set on the customer. Other fields on a
      # customer are currently immutable.
      sig do
        params(
          customer_id: String,
          accounting_sync_configuration:
            T.nilable(Orb::NewAccountingSyncConfiguration::OrHash),
          additional_emails: T.nilable(T::Array[String]),
          auto_collection: T.nilable(T::Boolean),
          auto_issuance: T.nilable(T::Boolean),
          billing_address: T.nilable(Orb::AddressInput::OrHash),
          billing_entity_id: T.nilable(String),
          currency: T.nilable(String),
          default_payment_method_id: T.nilable(String),
          email: T.nilable(String),
          email_delivery: T.nilable(T::Boolean),
          external_customer_id: T.nilable(String),
          hierarchy: T.nilable(Orb::CustomerHierarchyConfig::OrHash),
          invoicing_provider_configuration:
            T.nilable(
              Orb::CustomerUpdateParams::InvoicingProviderConfiguration::OrHash
            ),
          metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
          name: T.nilable(String),
          payment_configuration:
            T.nilable(Orb::CustomerUpdateParams::PaymentConfiguration::OrHash),
          payment_provider:
            T.nilable(Orb::CustomerUpdateParams::PaymentProvider::OrSymbol),
          payment_provider_id: T.nilable(String),
          reporting_configuration:
            T.nilable(Orb::NewReportingConfiguration::OrHash),
          shipping_address: T.nilable(Orb::AddressInput::OrHash),
          tax_configuration:
            T.nilable(
              T.any(
                Orb::NewAvalaraTaxConfiguration::OrHash,
                Orb::NewTaxJarConfiguration::OrHash,
                Orb::NewSphereConfiguration::OrHash,
                Orb::CustomerUpdateParams::TaxConfiguration::Numeral::OrHash,
                Orb::CustomerUpdateParams::TaxConfiguration::Anrok::OrHash,
                Orb::CustomerUpdateParams::TaxConfiguration::Stripe::OrHash,
                Orb::CustomerUpdateParams::TaxConfiguration::Taxwire::OrHash
              )
            ),
          tax_id: T.nilable(Orb::CustomerTaxID::OrHash),
          tax_ids: T.nilable(T::Array[Orb::CustomerTaxID::OrHash]),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Customer)
      end
      def update(
        customer_id,
        accounting_sync_configuration: nil,
        # Additional email addresses for this customer. If populated, these email
        # addresses will be CC'd for customer communications. The total number of email
        # addresses (including the primary email) cannot exceed 50.
        additional_emails: nil,
        # Used to determine if invoices for this customer will automatically attempt to
        # charge a saved payment method, if available. This parameter defaults to `True`
        # when a payment provider is provided on customer creation.
        auto_collection: nil,
        # Used to determine if invoices for this customer will be automatically issued. If
        # true, invoices will be automatically issued. If false, invoices will require
        # manual approval.If `null` is specified, the customer's auto issuance setting
        # will be inherited from the account-level setting.
        auto_issuance: nil,
        billing_address: nil,
        # The Orb ID of the active billing entity to set as this customer's default
        # entity. Pass `null` to clear it.
        billing_entity_id: nil,
        # An ISO 4217 currency string used for the customer's invoices and balance. This
        # can only be set if the customer does not already have a currency configured. If
        # not set at creation or update time, it will be set at subscription creation
        # time.
        currency: nil,
        # The Orb ID of the payment method to set as this customer's default. Pass `null`
        # to clear the customer's default payment method.
        default_payment_method_id: nil,
        # A valid customer email, to be used for invoicing and notifications.
        email: nil,
        email_delivery: nil,
        # The external customer ID. This can only be set if the customer has no existing
        # external customer ID. Since this action may change usage quantities for all
        # existing subscriptions, it is disallowed if the customer has issued invoices
        # with usage line items and subject to the same restrictions as backdated
        # subscription creation.
        external_customer_id: nil,
        # The hierarchical relationships for this customer.
        hierarchy: nil,
        # Settings Orb passes to a third-party invoicing provider (currently Stripe
        # Invoicing) when it creates this customer's invoices there. Only used when the
        # customer's `payment_provider` is `stripe_invoice`; it has no effect on invoices
        # issued through Orb Invoicing. Applies to invoices synced after it's set. To
        # limit the payment methods Orb uses when it collects payment itself, use
        # `payment_configuration`. Replaces the customer's current invoicing provider
        # configuration; pass `null` to clear it.
        invoicing_provider_configuration: nil,
        # User-specified key/value pairs for the resource. Individual keys can be removed
        # by setting the value to `null`, and the entire metadata mapping can be cleared
        # by setting `metadata` to `null`.
        metadata: nil,
        # The full name of the customer
        name: nil,
        # Payment configuration for the customer, applicable when using Orb Invoicing with
        # a supported payment provider such as Stripe.
        payment_configuration: nil,
        # This is used for creating charges or invoices in an external system via Orb.
        # When not in test mode:
        #
        # - the connection must first be configured in the Orb webapp.
        # - if the provider is an invoicing provider (`stripe_invoice`, `quickbooks`,
        #   `bill.com`, `netsuite`), any product mappings must first be configured with
        #   the Orb team.
        payment_provider: nil,
        # The ID of this customer in an external payments solution, such as Stripe. This
        # is used for creating charges or invoices in the external system via Orb.
        payment_provider_id: nil,
        reporting_configuration: nil,
        shipping_address: nil,
        tax_configuration: nil,
        # Tax IDs are commonly required to be displayed on customer invoices, which are
        # added to the headers of invoices.
        #
        # ### Supported Tax ID Countries and Types
        #
        # | Country                | Type         | Description                                                                                             |
        # | ---------------------- | ------------ | ------------------------------------------------------------------------------------------------------- |
        # | Albania                | `al_tin`     | Albania Tax Identification Number                                                                       |
        # | Andorra                | `ad_nrt`     | Andorran NRT Number                                                                                     |
        # | Angola                 | `ao_tin`     | Angola Tax Identification Number                                                                        |
        # | Argentina              | `ar_cuit`    | Argentinian Tax ID Number                                                                               |
        # | Armenia                | `am_tin`     | Armenia Tax Identification Number                                                                       |
        # | Aruba                  | `aw_tin`     | Aruba Tax Identification Number                                                                         |
        # | Australia              | `au_abn`     | Australian Business Number (AU ABN)                                                                     |
        # | Australia              | `au_arn`     | Australian Taxation Office Reference Number                                                             |
        # | Austria                | `eu_vat`     | European VAT Number                                                                                     |
        # | Azerbaijan             | `az_tin`     | Azerbaijan Tax Identification Number                                                                    |
        # | Bahamas                | `bs_tin`     | Bahamas Tax Identification Number                                                                       |
        # | Bahrain                | `bh_vat`     | Bahraini VAT Number                                                                                     |
        # | Bangladesh             | `bd_bin`     | Bangladesh Business Identification Number                                                               |
        # | Barbados               | `bb_tin`     | Barbados Tax Identification Number                                                                      |
        # | Belarus                | `by_tin`     | Belarus TIN Number                                                                                      |
        # | Belgium                | `eu_vat`     | European VAT Number                                                                                     |
        # | Benin                  | `bj_ifu`     | Benin Tax Identification Number (Identifiant Fiscal Unique)                                             |
        # | Bolivia                | `bo_tin`     | Bolivian Tax ID                                                                                         |
        # | Bosnia and Herzegovina | `ba_tin`     | Bosnia and Herzegovina Tax Identification Number                                                        |
        # | Brazil                 | `br_cnpj`    | Brazilian CNPJ Number                                                                                   |
        # | Brazil                 | `br_cpf`     | Brazilian CPF Number                                                                                    |
        # | Bulgaria               | `bg_uic`     | Bulgaria Unified Identification Code                                                                    |
        # | Bulgaria               | `eu_vat`     | European VAT Number                                                                                     |
        # | Burkina Faso           | `bf_ifu`     | Burkina Faso Tax Identification Number (Numéro d'Identifiant Fiscal Unique)                             |
        # | Cambodia               | `kh_tin`     | Cambodia Tax Identification Number                                                                      |
        # | Cameroon               | `cm_niu`     | Cameroon Tax Identification Number (Numéro d'Identifiant fiscal Unique)                                 |
        # | Canada                 | `ca_bn`      | Canadian BN                                                                                             |
        # | Canada                 | `ca_gst_hst` | Canadian GST/HST Number                                                                                 |
        # | Canada                 | `ca_pst_bc`  | Canadian PST Number (British Columbia)                                                                  |
        # | Canada                 | `ca_pst_mb`  | Canadian PST Number (Manitoba)                                                                          |
        # | Canada                 | `ca_pst_sk`  | Canadian PST Number (Saskatchewan)                                                                      |
        # | Canada                 | `ca_qst`     | Canadian QST Number (Québec)                                                                            |
        # | Cape Verde             | `cv_nif`     | Cape Verde Tax Identification Number (Número de Identificação Fiscal)                                   |
        # | Chile                  | `cl_tin`     | Chilean TIN                                                                                             |
        # | China                  | `cn_tin`     | Chinese Tax ID                                                                                          |
        # | Colombia               | `co_nit`     | Colombian NIT Number                                                                                    |
        # | Congo-Kinshasa         | `cd_nif`     | Congo (DR) Tax Identification Number (Número de Identificação Fiscal)                                   |
        # | Costa Rica             | `cr_tin`     | Costa Rican Tax ID                                                                                      |
        # | Croatia                | `eu_vat`     | European VAT Number                                                                                     |
        # | Croatia                | `hr_oib`     | Croatian Personal Identification Number (OIB)                                                           |
        # | Cyprus                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Czech Republic         | `eu_vat`     | European VAT Number                                                                                     |
        # | Denmark                | `eu_vat`     | European VAT Number                                                                                     |
        # | Dominican Republic     | `do_rcn`     | Dominican RCN Number                                                                                    |
        # | Ecuador                | `ec_ruc`     | Ecuadorian RUC Number                                                                                   |
        # | Egypt                  | `eg_tin`     | Egyptian Tax Identification Number                                                                      |
        # | El Salvador            | `sv_nit`     | El Salvadorian NIT Number                                                                               |
        # | Estonia                | `eu_vat`     | European VAT Number                                                                                     |
        # | Ethiopia               | `et_tin`     | Ethiopia Tax Identification Number                                                                      |
        # | European Union         | `eu_oss_vat` | European One Stop Shop VAT Number for non-Union scheme                                                  |
        # | Faroe Islands          | `fo_vat`     | Faroe Islands VAT Number                                                                                |
        # | Finland                | `eu_vat`     | European VAT Number                                                                                     |
        # | France                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Georgia                | `ge_vat`     | Georgian VAT                                                                                            |
        # | Germany                | `de_stn`     | German Tax Number (Steuernummer)                                                                        |
        # | Germany                | `eu_vat`     | European VAT Number                                                                                     |
        # | Gibraltar              | `gi_tin`     | Gibraltar Tax Identification Number                                                                     |
        # | Greece                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Guinea                 | `gn_nif`     | Guinea Tax Identification Number (Número de Identificação Fiscal)                                       |
        # | Hong Kong              | `hk_br`      | Hong Kong BR Number                                                                                     |
        # | Hungary                | `eu_vat`     | European VAT Number                                                                                     |
        # | Hungary                | `hu_tin`     | Hungary Tax Number (adószám)                                                                            |
        # | Iceland                | `is_vat`     | Icelandic VAT                                                                                           |
        # | India                  | `in_gst`     | Indian GST Number                                                                                       |
        # | Indonesia              | `id_npwp`    | Indonesian NPWP Number                                                                                  |
        # | Ireland                | `eu_vat`     | European VAT Number                                                                                     |
        # | Israel                 | `il_vat`     | Israel VAT                                                                                              |
        # | Italy                  | `eu_vat`     | European VAT Number                                                                                     |
        # | Italy                  | `it_cf`      | Italian Codice Fiscale Number                                                                           |
        # | Japan                  | `jp_cn`      | Japanese Corporate Number (_Hōjin Bangō_)                                                               |
        # | Japan                  | `jp_rn`      | Japanese Registered Foreign Businesses' Registration Number (_Tōroku Kokugai Jigyōsha no Tōroku Bangō_) |
        # | Japan                  | `jp_trn`     | Japanese Tax Registration Number (_Tōroku Bangō_)                                                       |
        # | Kazakhstan             | `kz_bin`     | Kazakhstani Business Identification Number                                                              |
        # | Kenya                  | `ke_pin`     | Kenya Revenue Authority Personal Identification Number                                                  |
        # | Kyrgyzstan             | `kg_tin`     | Kyrgyzstan Tax Identification Number                                                                    |
        # | Laos                   | `la_tin`     | Laos Tax Identification Number                                                                          |
        # | Latvia                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Liechtenstein          | `li_uid`     | Liechtensteinian UID Number                                                                             |
        # | Liechtenstein          | `li_vat`     | Liechtenstein VAT Number                                                                                |
        # | Lithuania              | `eu_vat`     | European VAT Number                                                                                     |
        # | Luxembourg             | `eu_vat`     | European VAT Number                                                                                     |
        # | Malaysia               | `my_frp`     | Malaysian FRP Number                                                                                    |
        # | Malaysia               | `my_itn`     | Malaysian ITN                                                                                           |
        # | Malaysia               | `my_sst`     | Malaysian SST Number                                                                                    |
        # | Malta                  | `eu_vat`     | European VAT Number                                                                                     |
        # | Mauritania             | `mr_nif`     | Mauritania Tax Identification Number (Número de Identificação Fiscal)                                   |
        # | Mexico                 | `mx_rfc`     | Mexican RFC Number                                                                                      |
        # | Moldova                | `md_vat`     | Moldova VAT Number                                                                                      |
        # | Montenegro             | `me_pib`     | Montenegro PIB Number                                                                                   |
        # | Morocco                | `ma_vat`     | Morocco VAT Number                                                                                      |
        # | Nepal                  | `np_pan`     | Nepal PAN Number                                                                                        |
        # | Netherlands            | `eu_vat`     | European VAT Number                                                                                     |
        # | New Zealand            | `nz_gst`     | New Zealand GST Number                                                                                  |
        # | Nigeria                | `ng_tin`     | Nigerian Tax Identification Number                                                                      |
        # | North Macedonia        | `mk_vat`     | North Macedonia VAT Number                                                                              |
        # | Northern Ireland       | `eu_vat`     | Northern Ireland VAT Number                                                                             |
        # | Norway                 | `no_vat`     | Norwegian VAT Number                                                                                    |
        # | Norway                 | `no_voec`    | Norwegian VAT on e-commerce Number                                                                      |
        # | Oman                   | `om_vat`     | Omani VAT Number                                                                                        |
        # | Paraguay               | `py_ruc`     | Paraguayan RUC Number                                                                                   |
        # | Peru                   | `pe_ruc`     | Peruvian RUC Number                                                                                     |
        # | Philippines            | `ph_tin`     | Philippines Tax Identification Number                                                                   |
        # | Poland                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Poland                 | `pl_nip`     | Polish Tax ID Number                                                                                    |
        # | Portugal               | `eu_vat`     | European VAT Number                                                                                     |
        # | Romania                | `eu_vat`     | European VAT Number                                                                                     |
        # | Romania                | `ro_tin`     | Romanian Tax ID Number                                                                                  |
        # | Russia                 | `ru_inn`     | Russian INN                                                                                             |
        # | Russia                 | `ru_kpp`     | Russian KPP                                                                                             |
        # | Saudi Arabia           | `sa_vat`     | Saudi Arabia VAT                                                                                        |
        # | Senegal                | `sn_ninea`   | Senegal NINEA Number                                                                                    |
        # | Serbia                 | `rs_pib`     | Serbian PIB Number                                                                                      |
        # | Singapore              | `sg_gst`     | Singaporean GST                                                                                         |
        # | Singapore              | `sg_uen`     | Singaporean UEN                                                                                         |
        # | Slovakia               | `eu_vat`     | European VAT Number                                                                                     |
        # | Slovenia               | `eu_vat`     | European VAT Number                                                                                     |
        # | Slovenia               | `si_tin`     | Slovenia Tax Number (davčna številka)                                                                   |
        # | South Africa           | `za_vat`     | South African VAT Number                                                                                |
        # | South Korea            | `kr_brn`     | Korean BRN                                                                                              |
        # | Spain                  | `es_cif`     | Spanish NIF Number (previously Spanish CIF Number)                                                      |
        # | Spain                  | `eu_vat`     | European VAT Number                                                                                     |
        # | Sri Lanka              | `lk_vat`     | Sri Lanka VAT Number                                                                                    |
        # | Suriname               | `sr_fin`     | Suriname FIN Number                                                                                     |
        # | Sweden                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Switzerland            | `ch_uid`     | Switzerland UID Number                                                                                  |
        # | Switzerland            | `ch_vat`     | Switzerland VAT Number                                                                                  |
        # | Taiwan                 | `tw_vat`     | Taiwanese VAT                                                                                           |
        # | Tajikistan             | `tj_tin`     | Tajikistan Tax Identification Number                                                                    |
        # | Tanzania               | `tz_vat`     | Tanzania VAT Number                                                                                     |
        # | Thailand               | `th_vat`     | Thai VAT                                                                                                |
        # | Turkey                 | `tr_tin`     | Turkish Tax Identification Number                                                                       |
        # | Uganda                 | `ug_tin`     | Uganda Tax Identification Number                                                                        |
        # | Ukraine                | `ua_vat`     | Ukrainian VAT                                                                                           |
        # | United Arab Emirates   | `ae_trn`     | United Arab Emirates TRN                                                                                |
        # | United Kingdom         | `gb_vat`     | United Kingdom VAT Number                                                                               |
        # | United States          | `us_ein`     | United States EIN                                                                                       |
        # | Uruguay                | `uy_ruc`     | Uruguayan RUC Number                                                                                    |
        # | Uzbekistan             | `uz_tin`     | Uzbekistan TIN Number                                                                                   |
        # | Uzbekistan             | `uz_vat`     | Uzbekistan VAT Number                                                                                   |
        # | Venezuela              | `ve_rif`     | Venezuelan RIF Number                                                                                   |
        # | Vietnam                | `vn_tin`     | Vietnamese Tax ID Number                                                                                |
        # | Zambia                 | `zm_tin`     | Zambia Tax Identification Number                                                                        |
        # | Zimbabwe               | `zw_tin`     | Zimbabwe Tax Identification Number                                                                      |
        tax_id: nil,
        # Every tax ID for a customer that holds more than one, for example a federal and
        # a provincial registration. Replaces all of the customer's tax IDs when sent;
        # can't be sent with `tax_id`.
        tax_ids: nil,
        request_options: {}
      )
      end

      # This endpoint returns a list of all customers for an account. The list of
      # customers is ordered starting from the most recently created customer. This
      # endpoint follows Orb's
      # [standardized pagination format](/api-reference/pagination).
      #
      # See [Customer](/core-concepts##customer) for an overview of the customer model.
      sig do
        params(
          created_at_gt: T.nilable(Time),
          created_at_gte: T.nilable(Time),
          created_at_lt: T.nilable(Time),
          created_at_lte: T.nilable(Time),
          cursor: T.nilable(String),
          limit: Integer,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Internal::Page[Orb::Customer])
      end
      def list(
        created_at_gt: nil,
        created_at_gte: nil,
        created_at_lt: nil,
        created_at_lte: nil,
        # Cursor for pagination. This can be populated by the `next_cursor` value returned
        # from the initial request.
        cursor: nil,
        # The number of items to fetch. Defaults to 20.
        limit: nil,
        request_options: {}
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
      sig do
        params(
          customer_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).void
      end
      def delete(customer_id, request_options: {})
      end

      # Creates a portal session for the customer, returning a short-lived URL that
      # provides authenticated access to the customer's billing portal. The session
      # expires after `expires_in_minutes` (default 60, max 180). By default, creating a
      # new session invalidates any other active portal sessions for the customer; pass
      # `invalidate_existing=false` to allow concurrent sessions.
      sig do
        params(
          customer_id: String,
          expires_in_minutes: Integer,
          invalidate_existing: T::Boolean,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Models::CustomerCreatePortalSessionResponse)
      end
      def create_portal_session(
        customer_id,
        # Duration in minutes until the portal session expires. Defaults to 60.
        # Maximum 180.
        expires_in_minutes: nil,
        # When true (default), creating this session soft-deletes any other active portal
        # sessions for the customer. Set to false to allow concurrent sessions — useful
        # when minting portal links for multiple authenticated end-users at once. The
        # customer's permanent portal link (if any) is never invalidated by this.
        invalidate_existing: nil,
        request_options: {}
      )
      end

      # Creates a portal session for the customer, returning a short-lived URL that
      # provides authenticated access to the customer's billing portal. The session
      # expires after `expires_in_minutes` (default 60, max 180). By default, creating a
      # new session invalidates any other active portal sessions for the customer; pass
      # `invalidate_existing=false` to allow concurrent sessions.
      sig do
        params(
          external_customer_id: String,
          expires_in_minutes: Integer,
          invalidate_existing: T::Boolean,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Models::CustomerCreatePortalSessionByExternalIDResponse)
      end
      def create_portal_session_by_external_id(
        external_customer_id,
        # Duration in minutes until the portal session expires. Defaults to 60.
        # Maximum 180.
        expires_in_minutes: nil,
        # When true (default), creating this session soft-deletes any other active portal
        # sessions for the customer. Set to false to allow concurrent sessions — useful
        # when minting portal links for multiple authenticated end-users at once. The
        # customer's permanent portal link (if any) is never invalidated by this.
        invalidate_existing: nil,
        request_options: {}
      )
      end

      # This endpoint is used to fetch customer details given an identifier. If the
      # `Customer` is in the process of being deleted, only the properties `id` and
      # `deleted: true` will be returned.
      #
      # See the [Customer resource](/core-concepts#customer) for a full discussion of
      # the Customer model.
      sig do
        params(
          customer_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Customer)
      end
      def fetch(customer_id, request_options: {})
      end

      # This endpoint is used to fetch customer details given an `external_customer_id`
      # (see [Customer ID Aliases](/events-and-metrics/customer-aliases)).
      #
      # Note that the resource and semantics of this endpoint exactly mirror
      # [Get Customer](fetch-customer).
      sig do
        params(
          external_customer_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Customer)
      end
      def fetch_by_external_id(external_customer_id, request_options: {})
      end

      # Resets the customer's permanent portal URL. The existing `portal_url` stops
      # working immediately and the returned customer has a new `portal_url`.
      # Short-lived URLs created with
      # [Create portal session](create-customer-portal-session) are not affected.
      sig do
        params(
          customer_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Customer)
      end
      def reset_portal_url(customer_id, request_options: {})
      end

      # Resets the customer's permanent portal URL. The existing `portal_url` stops
      # working immediately and the returned customer has a new `portal_url`.
      # Short-lived URLs created with
      # [Create portal session](create-customer-portal-session) are not affected.
      sig do
        params(
          external_customer_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Customer)
      end
      def reset_portal_url_by_external_id(
        external_customer_id,
        request_options: {}
      )
      end

      # Sync Orb's payment methods for the customer with their gateway.
      #
      # This method can be called before taking an action that may cause the customer to
      # be charged, ensuring that the most up-to-date payment method is charged.
      #
      # **Note**: This functionality is currently only available for Stripe.
      sig do
        params(
          customer_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).void
      end
      def sync_payment_methods_from_gateway(customer_id, request_options: {})
      end

      # Sync Orb's payment methods for the customer with their gateway.
      #
      # This method can be called before taking an action that may cause the customer to
      # be charged, ensuring that the most up-to-date payment method is charged.
      #
      # **Note**: This functionality is currently only available for Stripe.
      sig do
        params(
          external_customer_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).void
      end
      def sync_payment_methods_from_gateway_by_external_customer_id(
        external_customer_id,
        request_options: {}
      )
      end

      # This endpoint is used to update customer details given an `external_customer_id`
      # (see [Customer ID Aliases](/events-and-metrics/customer-aliases)). Note that the
      # resource and semantics of this endpoint exactly mirror
      # [Update Customer](update-customer).
      sig do
        params(
          id: String,
          accounting_sync_configuration:
            T.nilable(Orb::NewAccountingSyncConfiguration::OrHash),
          additional_emails: T.nilable(T::Array[String]),
          auto_collection: T.nilable(T::Boolean),
          auto_issuance: T.nilable(T::Boolean),
          billing_address: T.nilable(Orb::AddressInput::OrHash),
          billing_entity_id: T.nilable(String),
          currency: T.nilable(String),
          default_payment_method_id: T.nilable(String),
          email: T.nilable(String),
          email_delivery: T.nilable(T::Boolean),
          external_customer_id: T.nilable(String),
          hierarchy: T.nilable(Orb::CustomerHierarchyConfig::OrHash),
          invoicing_provider_configuration:
            T.nilable(
              Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::OrHash
            ),
          metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
          name: T.nilable(String),
          payment_configuration:
            T.nilable(
              Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::OrHash
            ),
          payment_provider:
            T.nilable(
              Orb::CustomerUpdateByExternalIDParams::PaymentProvider::OrSymbol
            ),
          payment_provider_id: T.nilable(String),
          reporting_configuration:
            T.nilable(Orb::NewReportingConfiguration::OrHash),
          shipping_address: T.nilable(Orb::AddressInput::OrHash),
          tax_configuration:
            T.nilable(
              T.any(
                Orb::NewAvalaraTaxConfiguration::OrHash,
                Orb::NewTaxJarConfiguration::OrHash,
                Orb::NewSphereConfiguration::OrHash,
                Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Numeral::OrHash,
                Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Anrok::OrHash,
                Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Stripe::OrHash,
                Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Taxwire::OrHash
              )
            ),
          tax_id: T.nilable(Orb::CustomerTaxID::OrHash),
          tax_ids: T.nilable(T::Array[Orb::CustomerTaxID::OrHash]),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Customer)
      end
      def update_by_external_id(
        id,
        accounting_sync_configuration: nil,
        # Additional email addresses for this customer. If populated, these email
        # addresses will be CC'd for customer communications. The total number of email
        # addresses (including the primary email) cannot exceed 50.
        additional_emails: nil,
        # Used to determine if invoices for this customer will automatically attempt to
        # charge a saved payment method, if available. This parameter defaults to `True`
        # when a payment provider is provided on customer creation.
        auto_collection: nil,
        # Used to determine if invoices for this customer will be automatically issued. If
        # true, invoices will be automatically issued. If false, invoices will require
        # manual approval.If `null` is specified, the customer's auto issuance setting
        # will be inherited from the account-level setting.
        auto_issuance: nil,
        billing_address: nil,
        # The Orb ID of the active billing entity to set as this customer's default
        # entity. Pass `null` to clear it.
        billing_entity_id: nil,
        # An ISO 4217 currency string used for the customer's invoices and balance. This
        # can only be set if the customer does not already have a currency configured. If
        # not set at creation or update time, it will be set at subscription creation
        # time.
        currency: nil,
        # The Orb ID of the payment method to set as this customer's default. Pass `null`
        # to clear the customer's default payment method.
        default_payment_method_id: nil,
        # A valid customer email, to be used for invoicing and notifications.
        email: nil,
        email_delivery: nil,
        # The external customer ID. This can only be set if the customer has no existing
        # external customer ID. Since this action may change usage quantities for all
        # existing subscriptions, it is disallowed if the customer has issued invoices
        # with usage line items and subject to the same restrictions as backdated
        # subscription creation.
        external_customer_id: nil,
        # The hierarchical relationships for this customer.
        hierarchy: nil,
        # Settings Orb passes to a third-party invoicing provider (currently Stripe
        # Invoicing) when it creates this customer's invoices there. Only used when the
        # customer's `payment_provider` is `stripe_invoice`; it has no effect on invoices
        # issued through Orb Invoicing. Applies to invoices synced after it's set. To
        # limit the payment methods Orb uses when it collects payment itself, use
        # `payment_configuration`. Replaces the customer's current invoicing provider
        # configuration; pass `null` to clear it.
        invoicing_provider_configuration: nil,
        # User-specified key/value pairs for the resource. Individual keys can be removed
        # by setting the value to `null`, and the entire metadata mapping can be cleared
        # by setting `metadata` to `null`.
        metadata: nil,
        # The full name of the customer
        name: nil,
        # Payment configuration for the customer, applicable when using Orb Invoicing with
        # a supported payment provider such as Stripe.
        payment_configuration: nil,
        # This is used for creating charges or invoices in an external system via Orb.
        # When not in test mode:
        #
        # - the connection must first be configured in the Orb webapp.
        # - if the provider is an invoicing provider (`stripe_invoice`, `quickbooks`,
        #   `bill.com`, `netsuite`), any product mappings must first be configured with
        #   the Orb team.
        payment_provider: nil,
        # The ID of this customer in an external payments solution, such as Stripe. This
        # is used for creating charges or invoices in the external system via Orb.
        payment_provider_id: nil,
        reporting_configuration: nil,
        shipping_address: nil,
        tax_configuration: nil,
        # Tax IDs are commonly required to be displayed on customer invoices, which are
        # added to the headers of invoices.
        #
        # ### Supported Tax ID Countries and Types
        #
        # | Country                | Type         | Description                                                                                             |
        # | ---------------------- | ------------ | ------------------------------------------------------------------------------------------------------- |
        # | Albania                | `al_tin`     | Albania Tax Identification Number                                                                       |
        # | Andorra                | `ad_nrt`     | Andorran NRT Number                                                                                     |
        # | Angola                 | `ao_tin`     | Angola Tax Identification Number                                                                        |
        # | Argentina              | `ar_cuit`    | Argentinian Tax ID Number                                                                               |
        # | Armenia                | `am_tin`     | Armenia Tax Identification Number                                                                       |
        # | Aruba                  | `aw_tin`     | Aruba Tax Identification Number                                                                         |
        # | Australia              | `au_abn`     | Australian Business Number (AU ABN)                                                                     |
        # | Australia              | `au_arn`     | Australian Taxation Office Reference Number                                                             |
        # | Austria                | `eu_vat`     | European VAT Number                                                                                     |
        # | Azerbaijan             | `az_tin`     | Azerbaijan Tax Identification Number                                                                    |
        # | Bahamas                | `bs_tin`     | Bahamas Tax Identification Number                                                                       |
        # | Bahrain                | `bh_vat`     | Bahraini VAT Number                                                                                     |
        # | Bangladesh             | `bd_bin`     | Bangladesh Business Identification Number                                                               |
        # | Barbados               | `bb_tin`     | Barbados Tax Identification Number                                                                      |
        # | Belarus                | `by_tin`     | Belarus TIN Number                                                                                      |
        # | Belgium                | `eu_vat`     | European VAT Number                                                                                     |
        # | Benin                  | `bj_ifu`     | Benin Tax Identification Number (Identifiant Fiscal Unique)                                             |
        # | Bolivia                | `bo_tin`     | Bolivian Tax ID                                                                                         |
        # | Bosnia and Herzegovina | `ba_tin`     | Bosnia and Herzegovina Tax Identification Number                                                        |
        # | Brazil                 | `br_cnpj`    | Brazilian CNPJ Number                                                                                   |
        # | Brazil                 | `br_cpf`     | Brazilian CPF Number                                                                                    |
        # | Bulgaria               | `bg_uic`     | Bulgaria Unified Identification Code                                                                    |
        # | Bulgaria               | `eu_vat`     | European VAT Number                                                                                     |
        # | Burkina Faso           | `bf_ifu`     | Burkina Faso Tax Identification Number (Numéro d'Identifiant Fiscal Unique)                             |
        # | Cambodia               | `kh_tin`     | Cambodia Tax Identification Number                                                                      |
        # | Cameroon               | `cm_niu`     | Cameroon Tax Identification Number (Numéro d'Identifiant fiscal Unique)                                 |
        # | Canada                 | `ca_bn`      | Canadian BN                                                                                             |
        # | Canada                 | `ca_gst_hst` | Canadian GST/HST Number                                                                                 |
        # | Canada                 | `ca_pst_bc`  | Canadian PST Number (British Columbia)                                                                  |
        # | Canada                 | `ca_pst_mb`  | Canadian PST Number (Manitoba)                                                                          |
        # | Canada                 | `ca_pst_sk`  | Canadian PST Number (Saskatchewan)                                                                      |
        # | Canada                 | `ca_qst`     | Canadian QST Number (Québec)                                                                            |
        # | Cape Verde             | `cv_nif`     | Cape Verde Tax Identification Number (Número de Identificação Fiscal)                                   |
        # | Chile                  | `cl_tin`     | Chilean TIN                                                                                             |
        # | China                  | `cn_tin`     | Chinese Tax ID                                                                                          |
        # | Colombia               | `co_nit`     | Colombian NIT Number                                                                                    |
        # | Congo-Kinshasa         | `cd_nif`     | Congo (DR) Tax Identification Number (Número de Identificação Fiscal)                                   |
        # | Costa Rica             | `cr_tin`     | Costa Rican Tax ID                                                                                      |
        # | Croatia                | `eu_vat`     | European VAT Number                                                                                     |
        # | Croatia                | `hr_oib`     | Croatian Personal Identification Number (OIB)                                                           |
        # | Cyprus                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Czech Republic         | `eu_vat`     | European VAT Number                                                                                     |
        # | Denmark                | `eu_vat`     | European VAT Number                                                                                     |
        # | Dominican Republic     | `do_rcn`     | Dominican RCN Number                                                                                    |
        # | Ecuador                | `ec_ruc`     | Ecuadorian RUC Number                                                                                   |
        # | Egypt                  | `eg_tin`     | Egyptian Tax Identification Number                                                                      |
        # | El Salvador            | `sv_nit`     | El Salvadorian NIT Number                                                                               |
        # | Estonia                | `eu_vat`     | European VAT Number                                                                                     |
        # | Ethiopia               | `et_tin`     | Ethiopia Tax Identification Number                                                                      |
        # | European Union         | `eu_oss_vat` | European One Stop Shop VAT Number for non-Union scheme                                                  |
        # | Faroe Islands          | `fo_vat`     | Faroe Islands VAT Number                                                                                |
        # | Finland                | `eu_vat`     | European VAT Number                                                                                     |
        # | France                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Georgia                | `ge_vat`     | Georgian VAT                                                                                            |
        # | Germany                | `de_stn`     | German Tax Number (Steuernummer)                                                                        |
        # | Germany                | `eu_vat`     | European VAT Number                                                                                     |
        # | Gibraltar              | `gi_tin`     | Gibraltar Tax Identification Number                                                                     |
        # | Greece                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Guinea                 | `gn_nif`     | Guinea Tax Identification Number (Número de Identificação Fiscal)                                       |
        # | Hong Kong              | `hk_br`      | Hong Kong BR Number                                                                                     |
        # | Hungary                | `eu_vat`     | European VAT Number                                                                                     |
        # | Hungary                | `hu_tin`     | Hungary Tax Number (adószám)                                                                            |
        # | Iceland                | `is_vat`     | Icelandic VAT                                                                                           |
        # | India                  | `in_gst`     | Indian GST Number                                                                                       |
        # | Indonesia              | `id_npwp`    | Indonesian NPWP Number                                                                                  |
        # | Ireland                | `eu_vat`     | European VAT Number                                                                                     |
        # | Israel                 | `il_vat`     | Israel VAT                                                                                              |
        # | Italy                  | `eu_vat`     | European VAT Number                                                                                     |
        # | Italy                  | `it_cf`      | Italian Codice Fiscale Number                                                                           |
        # | Japan                  | `jp_cn`      | Japanese Corporate Number (_Hōjin Bangō_)                                                               |
        # | Japan                  | `jp_rn`      | Japanese Registered Foreign Businesses' Registration Number (_Tōroku Kokugai Jigyōsha no Tōroku Bangō_) |
        # | Japan                  | `jp_trn`     | Japanese Tax Registration Number (_Tōroku Bangō_)                                                       |
        # | Kazakhstan             | `kz_bin`     | Kazakhstani Business Identification Number                                                              |
        # | Kenya                  | `ke_pin`     | Kenya Revenue Authority Personal Identification Number                                                  |
        # | Kyrgyzstan             | `kg_tin`     | Kyrgyzstan Tax Identification Number                                                                    |
        # | Laos                   | `la_tin`     | Laos Tax Identification Number                                                                          |
        # | Latvia                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Liechtenstein          | `li_uid`     | Liechtensteinian UID Number                                                                             |
        # | Liechtenstein          | `li_vat`     | Liechtenstein VAT Number                                                                                |
        # | Lithuania              | `eu_vat`     | European VAT Number                                                                                     |
        # | Luxembourg             | `eu_vat`     | European VAT Number                                                                                     |
        # | Malaysia               | `my_frp`     | Malaysian FRP Number                                                                                    |
        # | Malaysia               | `my_itn`     | Malaysian ITN                                                                                           |
        # | Malaysia               | `my_sst`     | Malaysian SST Number                                                                                    |
        # | Malta                  | `eu_vat`     | European VAT Number                                                                                     |
        # | Mauritania             | `mr_nif`     | Mauritania Tax Identification Number (Número de Identificação Fiscal)                                   |
        # | Mexico                 | `mx_rfc`     | Mexican RFC Number                                                                                      |
        # | Moldova                | `md_vat`     | Moldova VAT Number                                                                                      |
        # | Montenegro             | `me_pib`     | Montenegro PIB Number                                                                                   |
        # | Morocco                | `ma_vat`     | Morocco VAT Number                                                                                      |
        # | Nepal                  | `np_pan`     | Nepal PAN Number                                                                                        |
        # | Netherlands            | `eu_vat`     | European VAT Number                                                                                     |
        # | New Zealand            | `nz_gst`     | New Zealand GST Number                                                                                  |
        # | Nigeria                | `ng_tin`     | Nigerian Tax Identification Number                                                                      |
        # | North Macedonia        | `mk_vat`     | North Macedonia VAT Number                                                                              |
        # | Northern Ireland       | `eu_vat`     | Northern Ireland VAT Number                                                                             |
        # | Norway                 | `no_vat`     | Norwegian VAT Number                                                                                    |
        # | Norway                 | `no_voec`    | Norwegian VAT on e-commerce Number                                                                      |
        # | Oman                   | `om_vat`     | Omani VAT Number                                                                                        |
        # | Paraguay               | `py_ruc`     | Paraguayan RUC Number                                                                                   |
        # | Peru                   | `pe_ruc`     | Peruvian RUC Number                                                                                     |
        # | Philippines            | `ph_tin`     | Philippines Tax Identification Number                                                                   |
        # | Poland                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Poland                 | `pl_nip`     | Polish Tax ID Number                                                                                    |
        # | Portugal               | `eu_vat`     | European VAT Number                                                                                     |
        # | Romania                | `eu_vat`     | European VAT Number                                                                                     |
        # | Romania                | `ro_tin`     | Romanian Tax ID Number                                                                                  |
        # | Russia                 | `ru_inn`     | Russian INN                                                                                             |
        # | Russia                 | `ru_kpp`     | Russian KPP                                                                                             |
        # | Saudi Arabia           | `sa_vat`     | Saudi Arabia VAT                                                                                        |
        # | Senegal                | `sn_ninea`   | Senegal NINEA Number                                                                                    |
        # | Serbia                 | `rs_pib`     | Serbian PIB Number                                                                                      |
        # | Singapore              | `sg_gst`     | Singaporean GST                                                                                         |
        # | Singapore              | `sg_uen`     | Singaporean UEN                                                                                         |
        # | Slovakia               | `eu_vat`     | European VAT Number                                                                                     |
        # | Slovenia               | `eu_vat`     | European VAT Number                                                                                     |
        # | Slovenia               | `si_tin`     | Slovenia Tax Number (davčna številka)                                                                   |
        # | South Africa           | `za_vat`     | South African VAT Number                                                                                |
        # | South Korea            | `kr_brn`     | Korean BRN                                                                                              |
        # | Spain                  | `es_cif`     | Spanish NIF Number (previously Spanish CIF Number)                                                      |
        # | Spain                  | `eu_vat`     | European VAT Number                                                                                     |
        # | Sri Lanka              | `lk_vat`     | Sri Lanka VAT Number                                                                                    |
        # | Suriname               | `sr_fin`     | Suriname FIN Number                                                                                     |
        # | Sweden                 | `eu_vat`     | European VAT Number                                                                                     |
        # | Switzerland            | `ch_uid`     | Switzerland UID Number                                                                                  |
        # | Switzerland            | `ch_vat`     | Switzerland VAT Number                                                                                  |
        # | Taiwan                 | `tw_vat`     | Taiwanese VAT                                                                                           |
        # | Tajikistan             | `tj_tin`     | Tajikistan Tax Identification Number                                                                    |
        # | Tanzania               | `tz_vat`     | Tanzania VAT Number                                                                                     |
        # | Thailand               | `th_vat`     | Thai VAT                                                                                                |
        # | Turkey                 | `tr_tin`     | Turkish Tax Identification Number                                                                       |
        # | Uganda                 | `ug_tin`     | Uganda Tax Identification Number                                                                        |
        # | Ukraine                | `ua_vat`     | Ukrainian VAT                                                                                           |
        # | United Arab Emirates   | `ae_trn`     | United Arab Emirates TRN                                                                                |
        # | United Kingdom         | `gb_vat`     | United Kingdom VAT Number                                                                               |
        # | United States          | `us_ein`     | United States EIN                                                                                       |
        # | Uruguay                | `uy_ruc`     | Uruguayan RUC Number                                                                                    |
        # | Uzbekistan             | `uz_tin`     | Uzbekistan TIN Number                                                                                   |
        # | Uzbekistan             | `uz_vat`     | Uzbekistan VAT Number                                                                                   |
        # | Venezuela              | `ve_rif`     | Venezuelan RIF Number                                                                                   |
        # | Vietnam                | `vn_tin`     | Vietnamese Tax ID Number                                                                                |
        # | Zambia                 | `zm_tin`     | Zambia Tax Identification Number                                                                        |
        # | Zimbabwe               | `zw_tin`     | Zimbabwe Tax Identification Number                                                                      |
        tax_id: nil,
        # Every tax ID for a customer that holds more than one, for example a federal and
        # a provincial registration. Replaces all of the customer's tax IDs when sent;
        # can't be sent with `tax_id`.
        tax_ids: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Orb::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
