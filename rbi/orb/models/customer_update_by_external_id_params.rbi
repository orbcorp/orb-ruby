# typed: strong

module Orb
  module Models
    class CustomerUpdateByExternalIDParams < Orb::Internal::Type::BaseModel
      extend Orb::Internal::Type::RequestParameters::Converter
      include Orb::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Orb::CustomerUpdateByExternalIDParams, Orb::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :id

      sig { returns(T.nilable(Orb::NewAccountingSyncConfiguration)) }
      attr_reader :accounting_sync_configuration

      sig do
        params(
          accounting_sync_configuration:
            T.nilable(Orb::NewAccountingSyncConfiguration::OrHash)
        ).void
      end
      attr_writer :accounting_sync_configuration

      # Additional email addresses for this customer. If populated, these email
      # addresses will be CC'd for customer communications. The total number of email
      # addresses (including the primary email) cannot exceed 50.
      sig { returns(T.nilable(T::Array[String])) }
      attr_accessor :additional_emails

      # Used to determine if invoices for this customer will automatically attempt to
      # charge a saved payment method, if available. This parameter defaults to `True`
      # when a payment provider is provided on customer creation.
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :auto_collection

      # Used to determine if invoices for this customer will be automatically issued. If
      # true, invoices will be automatically issued. If false, invoices will require
      # manual approval.If `null` is specified, the customer's auto issuance setting
      # will be inherited from the account-level setting.
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :auto_issuance

      sig { returns(T.nilable(Orb::AddressInput)) }
      attr_reader :billing_address

      sig { params(billing_address: T.nilable(Orb::AddressInput::OrHash)).void }
      attr_writer :billing_address

      # The Orb ID of the active billing entity to set as this customer's default
      # entity. Pass `null` to clear it.
      sig { returns(T.nilable(String)) }
      attr_accessor :billing_entity_id

      # An ISO 4217 currency string used for the customer's invoices and balance. This
      # can only be set if the customer does not already have a currency configured. If
      # not set at creation or update time, it will be set at subscription creation
      # time.
      sig { returns(T.nilable(String)) }
      attr_accessor :currency

      # The Orb ID of the payment method to set as this customer's default. Pass `null`
      # to clear the customer's default payment method.
      sig { returns(T.nilable(String)) }
      attr_accessor :default_payment_method_id

      # A valid customer email, to be used for invoicing and notifications.
      sig { returns(T.nilable(String)) }
      attr_accessor :email

      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :email_delivery

      # The external customer ID. This can only be set if the customer has no existing
      # external customer ID. Since this action may change usage quantities for all
      # existing subscriptions, it is disallowed if the customer has issued invoices
      # with usage line items and subject to the same restrictions as backdated
      # subscription creation.
      sig { returns(T.nilable(String)) }
      attr_accessor :external_customer_id

      # The hierarchical relationships for this customer.
      sig { returns(T.nilable(Orb::CustomerHierarchyConfig)) }
      attr_reader :hierarchy

      sig do
        params(hierarchy: T.nilable(Orb::CustomerHierarchyConfig::OrHash)).void
      end
      attr_writer :hierarchy

      # Settings Orb passes to a third-party invoicing provider (currently Stripe
      # Invoicing) when it creates this customer's invoices there. Only used when the
      # customer's `payment_provider` is `stripe_invoice`; it has no effect on invoices
      # issued through Orb Invoicing. Applies to invoices synced after it's set. To
      # limit the payment methods Orb uses when it collects payment itself, use
      # `payment_configuration`. Replaces the customer's current invoicing provider
      # configuration; pass `null` to clear it.
      sig do
        returns(
          T.nilable(
            Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration
          )
        )
      end
      attr_reader :invoicing_provider_configuration

      sig do
        params(
          invoicing_provider_configuration:
            T.nilable(
              Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::OrHash
            )
        ).void
      end
      attr_writer :invoicing_provider_configuration

      # User-specified key/value pairs for the resource. Individual keys can be removed
      # by setting the value to `null`, and the entire metadata mapping can be cleared
      # by setting `metadata` to `null`.
      sig { returns(T.nilable(T::Hash[Symbol, T.nilable(String)])) }
      attr_accessor :metadata

      # The full name of the customer
      sig { returns(T.nilable(String)) }
      attr_accessor :name

      # Payment configuration for the customer, applicable when using Orb Invoicing with
      # a supported payment provider such as Stripe.
      sig do
        returns(
          T.nilable(Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration)
        )
      end
      attr_reader :payment_configuration

      sig do
        params(
          payment_configuration:
            T.nilable(
              Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::OrHash
            )
        ).void
      end
      attr_writer :payment_configuration

      # This is used for creating charges or invoices in an external system via Orb.
      # When not in test mode:
      #
      # - the connection must first be configured in the Orb webapp.
      # - if the provider is an invoicing provider (`stripe_invoice`, `quickbooks`,
      #   `bill.com`, `netsuite`), any product mappings must first be configured with
      #   the Orb team.
      sig do
        returns(
          T.nilable(
            Orb::CustomerUpdateByExternalIDParams::PaymentProvider::OrSymbol
          )
        )
      end
      attr_accessor :payment_provider

      # The ID of this customer in an external payments solution, such as Stripe. This
      # is used for creating charges or invoices in the external system via Orb.
      sig { returns(T.nilable(String)) }
      attr_accessor :payment_provider_id

      sig { returns(T.nilable(Orb::NewReportingConfiguration)) }
      attr_reader :reporting_configuration

      sig do
        params(
          reporting_configuration:
            T.nilable(Orb::NewReportingConfiguration::OrHash)
        ).void
      end
      attr_writer :reporting_configuration

      sig { returns(T.nilable(Orb::AddressInput)) }
      attr_reader :shipping_address

      sig do
        params(shipping_address: T.nilable(Orb::AddressInput::OrHash)).void
      end
      attr_writer :shipping_address

      sig do
        returns(
          T.nilable(
            T.any(
              Orb::NewAvalaraTaxConfiguration,
              Orb::NewTaxJarConfiguration,
              Orb::NewSphereConfiguration,
              Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Numeral,
              Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Anrok,
              Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Stripe,
              Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Taxwire
            )
          )
        )
      end
      attr_accessor :tax_configuration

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
      sig { returns(T.nilable(Orb::CustomerTaxID)) }
      attr_reader :tax_id

      sig { params(tax_id: T.nilable(Orb::CustomerTaxID::OrHash)).void }
      attr_writer :tax_id

      # Every tax ID for a customer that holds more than one, for example a federal and
      # a provincial registration. Replaces all of the customer's tax IDs when sent;
      # can't be sent with `tax_id`.
      sig { returns(T.nilable(T::Array[Orb::CustomerTaxID])) }
      attr_accessor :tax_ids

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
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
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

      sig do
        override.returns(
          {
            id: String,
            accounting_sync_configuration:
              T.nilable(Orb::NewAccountingSyncConfiguration),
            additional_emails: T.nilable(T::Array[String]),
            auto_collection: T.nilable(T::Boolean),
            auto_issuance: T.nilable(T::Boolean),
            billing_address: T.nilable(Orb::AddressInput),
            billing_entity_id: T.nilable(String),
            currency: T.nilable(String),
            default_payment_method_id: T.nilable(String),
            email: T.nilable(String),
            email_delivery: T.nilable(T::Boolean),
            external_customer_id: T.nilable(String),
            hierarchy: T.nilable(Orb::CustomerHierarchyConfig),
            invoicing_provider_configuration:
              T.nilable(
                Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration
              ),
            metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
            name: T.nilable(String),
            payment_configuration:
              T.nilable(
                Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration
              ),
            payment_provider:
              T.nilable(
                Orb::CustomerUpdateByExternalIDParams::PaymentProvider::OrSymbol
              ),
            payment_provider_id: T.nilable(String),
            reporting_configuration: T.nilable(Orb::NewReportingConfiguration),
            shipping_address: T.nilable(Orb::AddressInput),
            tax_configuration:
              T.nilable(
                T.any(
                  Orb::NewAvalaraTaxConfiguration,
                  Orb::NewTaxJarConfiguration,
                  Orb::NewSphereConfiguration,
                  Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Numeral,
                  Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Anrok,
                  Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Stripe,
                  Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Taxwire
                )
              ),
            tax_id: T.nilable(Orb::CustomerTaxID),
            tax_ids: T.nilable(T::Array[Orb::CustomerTaxID]),
            request_options: Orb::RequestOptions
          }
        )
      end
      def to_hash
      end

      class InvoicingProviderConfiguration < Orb::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration,
              Orb::Internal::AnyHash
            )
          end

        # Settings for each third-party invoicing provider. Each provider can appear at
        # most once.
        sig do
          returns(
            T.nilable(
              T::Array[
                Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider
              ]
            )
          )
        end
        attr_reader :invoicing_providers

        sig do
          params(
            invoicing_providers:
              T::Array[
                Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::OrHash
              ]
          ).void
        end
        attr_writer :invoicing_providers

        # Settings Orb passes to a third-party invoicing provider (currently Stripe
        # Invoicing) when it creates this customer's invoices there. Only used when the
        # customer's `payment_provider` is `stripe_invoice`; it has no effect on invoices
        # issued through Orb Invoicing. Applies to invoices synced after it's set. To
        # limit the payment methods Orb uses when it collects payment itself, use
        # `payment_configuration`. Replaces the customer's current invoicing provider
        # configuration; pass `null` to clear it.
        sig do
          params(
            invoicing_providers:
              T::Array[
                Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::OrHash
              ]
          ).returns(T.attached_class)
        end
        def self.new(
          # Settings for each third-party invoicing provider. Each provider can appear at
          # most once.
          invoicing_providers: nil
        )
        end

        sig do
          override.returns(
            {
              invoicing_providers:
                T::Array[
                  Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider
                ]
            }
          )
        end
        def to_hash
        end

        class InvoicingProvider < Orb::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider,
                Orb::Internal::AnyHash
              )
            end

          # The third-party invoicing provider these settings are for. `stripe` is Stripe
          # Invoicing.
          sig do
            returns(
              Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::ProviderType::OrSymbol
            )
          end
          attr_accessor :provider_type

          # Up to 4 name-value pairs shown on the Stripe invoice. When unset, Stripe adds
          # the Stripe customer's default custom fields; an empty list sends none.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::CustomField
                ]
              )
            )
          end
          attr_accessor :custom_fields

          # Footer text shown on the Stripe invoice.
          sig { returns(T.nilable(String)) }
          attr_accessor :footer

          # Stripe payment method types offered on the invoice, sent as
          # `payment_settings.payment_method_types`. Not sent when Stripe charges the
          # invoice automatically.
          sig { returns(T.nilable(T::Array[String])) }
          attr_accessor :payment_method_types

          # ID of the Stripe invoice rendering template to use, sent as
          # `rendering.template`.
          sig { returns(T.nilable(String)) }
          attr_accessor :rendering_template

          # Settings for one third-party invoicing provider. A setting left null isn't sent,
          # so the provider's own default applies.
          sig do
            params(
              provider_type:
                Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::ProviderType::OrSymbol,
              custom_fields:
                T.nilable(
                  T::Array[
                    Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::CustomField::OrHash
                  ]
                ),
              footer: T.nilable(String),
              payment_method_types: T.nilable(T::Array[String]),
              rendering_template: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The third-party invoicing provider these settings are for. `stripe` is Stripe
            # Invoicing.
            provider_type:,
            # Up to 4 name-value pairs shown on the Stripe invoice. When unset, Stripe adds
            # the Stripe customer's default custom fields; an empty list sends none.
            custom_fields: nil,
            # Footer text shown on the Stripe invoice.
            footer: nil,
            # Stripe payment method types offered on the invoice, sent as
            # `payment_settings.payment_method_types`. Not sent when Stripe charges the
            # invoice automatically.
            payment_method_types: nil,
            # ID of the Stripe invoice rendering template to use, sent as
            # `rendering.template`.
            rendering_template: nil
          )
          end

          sig do
            override.returns(
              {
                provider_type:
                  Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::ProviderType::OrSymbol,
                custom_fields:
                  T.nilable(
                    T::Array[
                      Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::CustomField
                    ]
                  ),
                footer: T.nilable(String),
                payment_method_types: T.nilable(T::Array[String]),
                rendering_template: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          # The third-party invoicing provider these settings are for. `stripe` is Stripe
          # Invoicing.
          module ProviderType
            extend Orb::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::ProviderType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            STRIPE =
              T.let(
                :stripe,
                Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::ProviderType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::ProviderType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class CustomField < Orb::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Orb::CustomerUpdateByExternalIDParams::InvoicingProviderConfiguration::InvoicingProvider::CustomField,
                  Orb::Internal::AnyHash
                )
              end

            # The custom field's label, up to 40 characters.
            sig { returns(String) }
            attr_accessor :name

            # The custom field's value, up to 140 characters.
            sig { returns(String) }
            attr_accessor :value

            sig do
              params(name: String, value: String).returns(T.attached_class)
            end
            def self.new(
              # The custom field's label, up to 40 characters.
              name:,
              # The custom field's value, up to 140 characters.
              value:
            )
            end

            sig { override.returns({ name: String, value: String }) }
            def to_hash
            end
          end
        end
      end

      class PaymentConfiguration < Orb::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration,
              Orb::Internal::AnyHash
            )
          end

        # Provider-specific payment configuration.
        sig do
          returns(
            T.nilable(
              T::Array[
                Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider
              ]
            )
          )
        end
        attr_reader :payment_providers

        sig do
          params(
            payment_providers:
              T::Array[
                Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider::OrHash
              ]
          ).void
        end
        attr_writer :payment_providers

        # Payment configuration for the customer, applicable when using Orb Invoicing with
        # a supported payment provider such as Stripe.
        sig do
          params(
            payment_providers:
              T::Array[
                Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider::OrHash
              ]
          ).returns(T.attached_class)
        end
        def self.new(
          # Provider-specific payment configuration.
          payment_providers: nil
        )
        end

        sig do
          override.returns(
            {
              payment_providers:
                T::Array[
                  Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider
                ]
            }
          )
        end
        def to_hash
        end

        class PaymentProvider < Orb::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider,
                Orb::Internal::AnyHash
              )
            end

          # The payment provider to configure.
          sig do
            returns(
              Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider::ProviderType::OrSymbol
            )
          end
          attr_accessor :provider_type

          # The ID of a shared payment token granted by an agent to use as the default
          # payment instrument for this customer. When set, auto-collection will use this
          # token instead of the customer's default payment method.
          sig { returns(T.nilable(String)) }
          attr_accessor :default_shared_payment_token

          # List of Stripe payment method types to exclude for this customer. Excluded
          # payment methods will not be available for the customer to select during payment,
          # and will not be used for auto-collection. If a customer's default payment method
          # becomes excluded, Orb will attempt to use the next available compatible payment
          # method for auto-collection.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :excluded_payment_method_types

          sig { params(excluded_payment_method_types: T::Array[String]).void }
          attr_writer :excluded_payment_method_types

          sig do
            params(
              provider_type:
                Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider::ProviderType::OrSymbol,
              default_shared_payment_token: T.nilable(String),
              excluded_payment_method_types: T::Array[String]
            ).returns(T.attached_class)
          end
          def self.new(
            # The payment provider to configure.
            provider_type:,
            # The ID of a shared payment token granted by an agent to use as the default
            # payment instrument for this customer. When set, auto-collection will use this
            # token instead of the customer's default payment method.
            default_shared_payment_token: nil,
            # List of Stripe payment method types to exclude for this customer. Excluded
            # payment methods will not be available for the customer to select during payment,
            # and will not be used for auto-collection. If a customer's default payment method
            # becomes excluded, Orb will attempt to use the next available compatible payment
            # method for auto-collection.
            excluded_payment_method_types: nil
          )
          end

          sig do
            override.returns(
              {
                provider_type:
                  Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider::ProviderType::OrSymbol,
                default_shared_payment_token: T.nilable(String),
                excluded_payment_method_types: T::Array[String]
              }
            )
          end
          def to_hash
          end

          # The payment provider to configure.
          module ProviderType
            extend Orb::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider::ProviderType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            STRIPE =
              T.let(
                :stripe,
                Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider::ProviderType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Orb::CustomerUpdateByExternalIDParams::PaymentConfiguration::PaymentProvider::ProviderType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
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

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Orb::CustomerUpdateByExternalIDParams::PaymentProvider
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        QUICKBOOKS =
          T.let(
            :quickbooks,
            Orb::CustomerUpdateByExternalIDParams::PaymentProvider::TaggedSymbol
          )
        BILL_COM =
          T.let(
            :"bill.com",
            Orb::CustomerUpdateByExternalIDParams::PaymentProvider::TaggedSymbol
          )
        STRIPE_CHARGE =
          T.let(
            :stripe_charge,
            Orb::CustomerUpdateByExternalIDParams::PaymentProvider::TaggedSymbol
          )
        STRIPE_INVOICE =
          T.let(
            :stripe_invoice,
            Orb::CustomerUpdateByExternalIDParams::PaymentProvider::TaggedSymbol
          )
        NETSUITE =
          T.let(
            :netsuite,
            Orb::CustomerUpdateByExternalIDParams::PaymentProvider::TaggedSymbol
          )
        ADYEN =
          T.let(
            :adyen,
            Orb::CustomerUpdateByExternalIDParams::PaymentProvider::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Orb::CustomerUpdateByExternalIDParams::PaymentProvider::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      module TaxConfiguration
        extend Orb::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Orb::NewAvalaraTaxConfiguration,
              Orb::NewTaxJarConfiguration,
              Orb::NewSphereConfiguration,
              Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Numeral,
              Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Anrok,
              Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Stripe,
              Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Taxwire
            )
          end

        class Numeral < Orb::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Numeral,
                Orb::Internal::AnyHash
              )
            end

          sig { returns(T::Boolean) }
          attr_accessor :tax_exempt

          sig { returns(Symbol) }
          attr_accessor :tax_provider

          # Whether to automatically calculate tax for this customer. When null, inherits
          # from account-level setting. When true or false, overrides the account setting.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :automatic_tax_enabled

          sig do
            params(
              tax_exempt: T::Boolean,
              automatic_tax_enabled: T.nilable(T::Boolean),
              tax_provider: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            tax_exempt:,
            # Whether to automatically calculate tax for this customer. When null, inherits
            # from account-level setting. When true or false, overrides the account setting.
            automatic_tax_enabled: nil,
            tax_provider: :numeral
          )
          end

          sig do
            override.returns(
              {
                tax_exempt: T::Boolean,
                tax_provider: Symbol,
                automatic_tax_enabled: T.nilable(T::Boolean)
              }
            )
          end
          def to_hash
          end
        end

        class Anrok < Orb::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Anrok,
                Orb::Internal::AnyHash
              )
            end

          sig { returns(T::Boolean) }
          attr_accessor :tax_exempt

          sig { returns(Symbol) }
          attr_accessor :tax_provider

          # Whether to automatically calculate tax for this customer. When null, inherits
          # from account-level setting. When true or false, overrides the account setting.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :automatic_tax_enabled

          sig do
            params(
              tax_exempt: T::Boolean,
              automatic_tax_enabled: T.nilable(T::Boolean),
              tax_provider: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            tax_exempt:,
            # Whether to automatically calculate tax for this customer. When null, inherits
            # from account-level setting. When true or false, overrides the account setting.
            automatic_tax_enabled: nil,
            tax_provider: :anrok
          )
          end

          sig do
            override.returns(
              {
                tax_exempt: T::Boolean,
                tax_provider: Symbol,
                automatic_tax_enabled: T.nilable(T::Boolean)
              }
            )
          end
          def to_hash
          end
        end

        class Stripe < Orb::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Stripe,
                Orb::Internal::AnyHash
              )
            end

          sig { returns(T::Boolean) }
          attr_accessor :tax_exempt

          sig { returns(Symbol) }
          attr_accessor :tax_provider

          # Whether to automatically calculate tax for this customer. When null, inherits
          # from account-level setting. When true or false, overrides the account setting.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :automatic_tax_enabled

          sig do
            params(
              tax_exempt: T::Boolean,
              automatic_tax_enabled: T.nilable(T::Boolean),
              tax_provider: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            tax_exempt:,
            # Whether to automatically calculate tax for this customer. When null, inherits
            # from account-level setting. When true or false, overrides the account setting.
            automatic_tax_enabled: nil,
            tax_provider: :stripe
          )
          end

          sig do
            override.returns(
              {
                tax_exempt: T::Boolean,
                tax_provider: Symbol,
                automatic_tax_enabled: T.nilable(T::Boolean)
              }
            )
          end
          def to_hash
          end
        end

        class Taxwire < Orb::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Taxwire,
                Orb::Internal::AnyHash
              )
            end

          sig { returns(T::Boolean) }
          attr_accessor :tax_exempt

          sig { returns(Symbol) }
          attr_accessor :tax_provider

          # Whether to automatically calculate tax for this customer. When null, inherits
          # from account-level setting. When true or false, overrides the account setting.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :automatic_tax_enabled

          sig do
            params(
              tax_exempt: T::Boolean,
              automatic_tax_enabled: T.nilable(T::Boolean),
              tax_provider: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            tax_exempt:,
            # Whether to automatically calculate tax for this customer. When null, inherits
            # from account-level setting. When true or false, overrides the account setting.
            automatic_tax_enabled: nil,
            tax_provider: :taxwire
          )
          end

          sig do
            override.returns(
              {
                tax_exempt: T::Boolean,
                tax_provider: Symbol,
                automatic_tax_enabled: T.nilable(T::Boolean)
              }
            )
          end
          def to_hash
          end
        end

        sig do
          override.returns(
            T::Array[
              Orb::CustomerUpdateByExternalIDParams::TaxConfiguration::Variants
            ]
          )
        end
        def self.variants
        end
      end
    end
  end
end
