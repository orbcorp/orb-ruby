# typed: strong

module Orb
  module Models
    module Webhooks
      class InvoiceEditedStandardWebhookEvent < Orb::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent,
              Orb::Internal::AnyHash
            )
          end

        # The ID of this webhook event.
        sig { returns(String) }
        attr_accessor :id

        # The time at which this event was created, to the second.
        sig { returns(Time) }
        attr_accessor :created_at

        # An invoice without its line items, subtotal, discounts, minimums or maximums.
        # Fetch the invoice for those.
        sig do
          returns(Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice)
        end
        attr_reader :invoice

        sig do
          params(
            invoice:
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::OrHash
          ).void
        end
        attr_writer :invoice

        # The serialization style this payload was rendered in, as configured on the
        # endpoint.
        sig do
          returns(
            Orb::Webhooks::InvoiceEditedStandardWebhookEvent::PayloadStyle::TaggedSymbol
          )
        end
        attr_accessor :payload_style

        sig do
          returns(Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties)
        end
        attr_reader :properties

        sig do
          params(
            properties:
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::OrHash
          ).void
        end
        attr_writer :properties

        # The event this payload describes.
        sig do
          returns(
            Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Type::TaggedSymbol
          )
        end
        attr_accessor :type

        # Issued when a draft invoice has been edited.
        sig do
          params(
            id: String,
            created_at: Time,
            invoice:
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::OrHash,
            payload_style:
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent::PayloadStyle::OrSymbol,
            properties:
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::OrHash,
            type:
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The ID of this webhook event.
          id:,
          # The time at which this event was created, to the second.
          created_at:,
          # An invoice without its line items, subtotal, discounts, minimums or maximums.
          # Fetch the invoice for those.
          invoice:,
          # The serialization style this payload was rendered in, as configured on the
          # endpoint.
          payload_style:,
          properties:,
          # The event this payload describes.
          type:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              invoice:
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice,
              payload_style:
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::PayloadStyle::TaggedSymbol,
              properties:
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties,
              type:
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        class Invoice < Orb::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice,
                Orb::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          # This is the final amount required to be charged to the customer and reflects the
          # application of the customer balance to the `total` of the invoice.
          sig { returns(String) }
          attr_accessor :amount_due

          sig do
            returns(
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::AutoCollection
            )
          end
          attr_reader :auto_collection

          sig do
            params(
              auto_collection:
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::AutoCollection::OrHash
            ).void
          end
          attr_writer :auto_collection

          sig { returns(T.nilable(Orb::Address)) }
          attr_reader :billing_address

          sig { params(billing_address: T.nilable(Orb::Address::OrHash)).void }
          attr_writer :billing_address

          # The id of the billing entity that issues this invoice.
          sig { returns(T.nilable(String)) }
          attr_accessor :billing_entity_id

          # The creation time of the resource in Orb.
          sig { returns(Time) }
          attr_accessor :created_at

          # A list of credit notes associated with the invoice
          sig do
            returns(
              T::Array[
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CreditNote
              ]
            )
          end
          attr_accessor :credit_notes

          # An ISO 4217 currency string or `credits`
          sig { returns(String) }
          attr_accessor :currency

          sig { returns(Orb::CustomerMinified) }
          attr_reader :customer

          sig { params(customer: Orb::CustomerMinified::OrHash).void }
          attr_writer :customer

          sig do
            returns(
              T::Array[
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction
              ]
            )
          end
          attr_accessor :customer_balance_transactions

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
          attr_reader :customer_tax_id

          sig do
            params(customer_tax_id: T.nilable(Orb::CustomerTaxID::OrHash)).void
          end
          attr_writer :customer_tax_id

          # Every customer tax ID on the invoice. `customer_tax_id` is the first of these by
          # code.
          sig { returns(T::Array[Orb::CustomerTaxID]) }
          attr_accessor :customer_tax_ids

          # When the invoice payment is due. The due date is null if the invoice is not yet
          # finalized.
          sig { returns(T.nilable(Time)) }
          attr_accessor :due_date

          # If the invoice has a status of `draft`, this will be the time that the invoice
          # will be eligible to be issued, otherwise it will be `null`. If `auto-issue` is
          # true, the invoice will automatically begin issuing at this time.
          sig { returns(T.nilable(Time)) }
          attr_accessor :eligible_to_issue_at

          # A URL for the customer-facing invoice portal. This URL expires 60 days after the
          # link is generated, or 30 days after the invoice's due date — whichever is later.
          sig { returns(T.nilable(String)) }
          attr_accessor :hosted_invoice_url

          # The scheduled date of the invoice
          sig { returns(Time) }
          attr_accessor :invoice_date

          # Automatically generated invoice number to help track and reconcile invoices.
          # Invoice numbers have a prefix such as `RFOBWG`. These can be sequential per
          # account or customer.
          sig { returns(String) }
          attr_accessor :invoice_number

          # The link to download the PDF representation of the `Invoice`.
          sig { returns(T.nilable(String)) }
          attr_accessor :invoice_pdf

          sig do
            returns(
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::InvoiceSource::TaggedSymbol
            )
          end
          attr_accessor :invoice_source

          # If the invoice failed to issue, this will be the last time it failed to issue
          # (even if it is now in a different state.)
          sig { returns(T.nilable(Time)) }
          attr_accessor :issue_failed_at

          # If the invoice has been issued, this will be the time it transitioned to
          # `issued` (even if it is now in a different state.)
          sig { returns(T.nilable(Time)) }
          attr_accessor :issued_at

          # Free-form text which is available on the invoice PDF and the Orb invoice portal.
          sig { returns(T.nilable(String)) }
          attr_accessor :memo

          # User specified key-value pairs for the resource. If not present, this defaults
          # to an empty dictionary. Individual keys can be removed by setting the value to
          # `null`, and the entire metadata mapping can be cleared by setting `metadata` to
          # `null`.
          sig { returns(T::Hash[Symbol, String]) }
          attr_accessor :metadata

          # If the invoice has a status of `paid`, this gives a timestamp when the invoice
          # was paid.
          sig { returns(T.nilable(Time)) }
          attr_accessor :paid_at

          # A list of payment attempts associated with the invoice
          sig do
            returns(
              T::Array[
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::PaymentAttempt
              ]
            )
          end
          attr_accessor :payment_attempts

          # If payment was attempted on this invoice but failed, this will be the time of
          # the most recent attempt.
          sig { returns(T.nilable(Time)) }
          attr_accessor :payment_failed_at

          # When payment for this invoice was received. For an invoice manually marked as
          # paid, this is the `payment_received_date` that was supplied. For an invoice paid
          # through a payment provider, this is the settlement time reported by that
          # provider. It is `null` for an invoice that became `paid` without a payment, such
          # as a $0 invoice or one fully covered by credit notes. By contrast, `paid_at` is
          # when the invoice reached the `paid` status in Orb.
          sig { returns(T.nilable(Time)) }
          attr_accessor :payment_received_at

          # If payment was attempted on this invoice, this will be the start time of the
          # most recent attempt. This field is especially useful for delayed-notification
          # payment mechanisms (like bank transfers), where payment can take 3 days or more.
          sig { returns(T.nilable(Time)) }
          attr_accessor :payment_started_at

          # If the invoice is in draft, this timestamp will reflect when the invoice is
          # scheduled to be issued.
          sig { returns(T.nilable(Time)) }
          attr_accessor :scheduled_issue_at

          # The latest `end_date` of the invoice's line items, including any line items
          # hidden because they have zero quantity. This is `null` when the invoice has no
          # line items.
          sig { returns(T.nilable(Time)) }
          attr_accessor :service_period_end

          # The earliest `start_date` of the invoice's line items, including any line items
          # hidden because they have zero quantity. This is `null` when the invoice has no
          # line items.
          sig { returns(T.nilable(Time)) }
          attr_accessor :service_period_start

          sig { returns(T.nilable(Orb::Address)) }
          attr_reader :shipping_address

          sig { params(shipping_address: T.nilable(Orb::Address::OrHash)).void }
          attr_writer :shipping_address

          sig do
            returns(
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::Status::TaggedSymbol
            )
          end
          attr_accessor :status

          sig { returns(T.nilable(Orb::SubscriptionMinified)) }
          attr_reader :subscription

          sig do
            params(
              subscription: T.nilable(Orb::SubscriptionMinified::OrHash)
            ).void
          end
          attr_writer :subscription

          # If the invoice failed to sync, this will be the last time an external invoicing
          # provider sync was attempted. This field will always be `null` for invoices using
          # Orb Invoicing.
          sig { returns(T.nilable(Time)) }
          attr_accessor :sync_failed_at

          # The total after any minimums and discounts have been applied.
          sig { returns(String) }
          attr_accessor :total

          # If the invoice has a status of `void`, this gives a timestamp when the invoice
          # was voided.
          sig { returns(T.nilable(Time)) }
          attr_accessor :voided_at

          # This is true if the invoice will be automatically issued in the future, and
          # false otherwise.
          sig { returns(T::Boolean) }
          attr_accessor :will_auto_issue

          # The date tax is calculated as of, when it differs from the invoice date. `null`
          # means the invoice date.
          sig { returns(T.nilable(Date)) }
          attr_accessor :tax_date

          # An invoice without its line items, subtotal, discounts, minimums or maximums.
          # Fetch the invoice for those.
          sig do
            params(
              id: String,
              amount_due: String,
              auto_collection:
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::AutoCollection::OrHash,
              billing_address: T.nilable(Orb::Address::OrHash),
              billing_entity_id: T.nilable(String),
              created_at: Time,
              credit_notes:
                T::Array[
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CreditNote::OrHash
                ],
              currency: String,
              customer: Orb::CustomerMinified::OrHash,
              customer_balance_transactions:
                T::Array[
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::OrHash
                ],
              customer_tax_id: T.nilable(Orb::CustomerTaxID::OrHash),
              customer_tax_ids: T::Array[Orb::CustomerTaxID::OrHash],
              due_date: T.nilable(Time),
              eligible_to_issue_at: T.nilable(Time),
              hosted_invoice_url: T.nilable(String),
              invoice_date: Time,
              invoice_number: String,
              invoice_pdf: T.nilable(String),
              invoice_source:
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::InvoiceSource::OrSymbol,
              issue_failed_at: T.nilable(Time),
              issued_at: T.nilable(Time),
              memo: T.nilable(String),
              metadata: T::Hash[Symbol, String],
              paid_at: T.nilable(Time),
              payment_attempts:
                T::Array[
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::PaymentAttempt::OrHash
                ],
              payment_failed_at: T.nilable(Time),
              payment_received_at: T.nilable(Time),
              payment_started_at: T.nilable(Time),
              scheduled_issue_at: T.nilable(Time),
              service_period_end: T.nilable(Time),
              service_period_start: T.nilable(Time),
              shipping_address: T.nilable(Orb::Address::OrHash),
              status:
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::Status::OrSymbol,
              subscription: T.nilable(Orb::SubscriptionMinified::OrHash),
              sync_failed_at: T.nilable(Time),
              total: String,
              voided_at: T.nilable(Time),
              will_auto_issue: T::Boolean,
              tax_date: T.nilable(Date)
            ).returns(T.attached_class)
          end
          def self.new(
            id:,
            # This is the final amount required to be charged to the customer and reflects the
            # application of the customer balance to the `total` of the invoice.
            amount_due:,
            auto_collection:,
            billing_address:,
            # The id of the billing entity that issues this invoice.
            billing_entity_id:,
            # The creation time of the resource in Orb.
            created_at:,
            # A list of credit notes associated with the invoice
            credit_notes:,
            # An ISO 4217 currency string or `credits`
            currency:,
            customer:,
            customer_balance_transactions:,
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
            customer_tax_id:,
            # Every customer tax ID on the invoice. `customer_tax_id` is the first of these by
            # code.
            customer_tax_ids:,
            # When the invoice payment is due. The due date is null if the invoice is not yet
            # finalized.
            due_date:,
            # If the invoice has a status of `draft`, this will be the time that the invoice
            # will be eligible to be issued, otherwise it will be `null`. If `auto-issue` is
            # true, the invoice will automatically begin issuing at this time.
            eligible_to_issue_at:,
            # A URL for the customer-facing invoice portal. This URL expires 60 days after the
            # link is generated, or 30 days after the invoice's due date — whichever is later.
            hosted_invoice_url:,
            # The scheduled date of the invoice
            invoice_date:,
            # Automatically generated invoice number to help track and reconcile invoices.
            # Invoice numbers have a prefix such as `RFOBWG`. These can be sequential per
            # account or customer.
            invoice_number:,
            # The link to download the PDF representation of the `Invoice`.
            invoice_pdf:,
            invoice_source:,
            # If the invoice failed to issue, this will be the last time it failed to issue
            # (even if it is now in a different state.)
            issue_failed_at:,
            # If the invoice has been issued, this will be the time it transitioned to
            # `issued` (even if it is now in a different state.)
            issued_at:,
            # Free-form text which is available on the invoice PDF and the Orb invoice portal.
            memo:,
            # User specified key-value pairs for the resource. If not present, this defaults
            # to an empty dictionary. Individual keys can be removed by setting the value to
            # `null`, and the entire metadata mapping can be cleared by setting `metadata` to
            # `null`.
            metadata:,
            # If the invoice has a status of `paid`, this gives a timestamp when the invoice
            # was paid.
            paid_at:,
            # A list of payment attempts associated with the invoice
            payment_attempts:,
            # If payment was attempted on this invoice but failed, this will be the time of
            # the most recent attempt.
            payment_failed_at:,
            # When payment for this invoice was received. For an invoice manually marked as
            # paid, this is the `payment_received_date` that was supplied. For an invoice paid
            # through a payment provider, this is the settlement time reported by that
            # provider. It is `null` for an invoice that became `paid` without a payment, such
            # as a $0 invoice or one fully covered by credit notes. By contrast, `paid_at` is
            # when the invoice reached the `paid` status in Orb.
            payment_received_at:,
            # If payment was attempted on this invoice, this will be the start time of the
            # most recent attempt. This field is especially useful for delayed-notification
            # payment mechanisms (like bank transfers), where payment can take 3 days or more.
            payment_started_at:,
            # If the invoice is in draft, this timestamp will reflect when the invoice is
            # scheduled to be issued.
            scheduled_issue_at:,
            # The latest `end_date` of the invoice's line items, including any line items
            # hidden because they have zero quantity. This is `null` when the invoice has no
            # line items.
            service_period_end:,
            # The earliest `start_date` of the invoice's line items, including any line items
            # hidden because they have zero quantity. This is `null` when the invoice has no
            # line items.
            service_period_start:,
            shipping_address:,
            status:,
            subscription:,
            # If the invoice failed to sync, this will be the last time an external invoicing
            # provider sync was attempted. This field will always be `null` for invoices using
            # Orb Invoicing.
            sync_failed_at:,
            # The total after any minimums and discounts have been applied.
            total:,
            # If the invoice has a status of `void`, this gives a timestamp when the invoice
            # was voided.
            voided_at:,
            # This is true if the invoice will be automatically issued in the future, and
            # false otherwise.
            will_auto_issue:,
            # The date tax is calculated as of, when it differs from the invoice date. `null`
            # means the invoice date.
            tax_date: nil
          )
          end

          sig do
            override.returns(
              {
                id: String,
                amount_due: String,
                auto_collection:
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::AutoCollection,
                billing_address: T.nilable(Orb::Address),
                billing_entity_id: T.nilable(String),
                created_at: Time,
                credit_notes:
                  T::Array[
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CreditNote
                  ],
                currency: String,
                customer: Orb::CustomerMinified,
                customer_balance_transactions:
                  T::Array[
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction
                  ],
                customer_tax_id: T.nilable(Orb::CustomerTaxID),
                customer_tax_ids: T::Array[Orb::CustomerTaxID],
                due_date: T.nilable(Time),
                eligible_to_issue_at: T.nilable(Time),
                hosted_invoice_url: T.nilable(String),
                invoice_date: Time,
                invoice_number: String,
                invoice_pdf: T.nilable(String),
                invoice_source:
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::InvoiceSource::TaggedSymbol,
                issue_failed_at: T.nilable(Time),
                issued_at: T.nilable(Time),
                memo: T.nilable(String),
                metadata: T::Hash[Symbol, String],
                paid_at: T.nilable(Time),
                payment_attempts:
                  T::Array[
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::PaymentAttempt
                  ],
                payment_failed_at: T.nilable(Time),
                payment_received_at: T.nilable(Time),
                payment_started_at: T.nilable(Time),
                scheduled_issue_at: T.nilable(Time),
                service_period_end: T.nilable(Time),
                service_period_start: T.nilable(Time),
                shipping_address: T.nilable(Orb::Address),
                status:
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::Status::TaggedSymbol,
                subscription: T.nilable(Orb::SubscriptionMinified),
                sync_failed_at: T.nilable(Time),
                total: String,
                voided_at: T.nilable(Time),
                will_auto_issue: T::Boolean,
                tax_date: T.nilable(Date)
              }
            )
          end
          def to_hash
          end

          class AutoCollection < Orb::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::AutoCollection,
                  Orb::Internal::AnyHash
                )
              end

            # True only if auto-collection is enabled for this invoice.
            sig { returns(T.nilable(T::Boolean)) }
            attr_accessor :enabled

            # If the invoice is scheduled for auto-collection, this field will reflect when
            # the next attempt will occur. If dunning has been exhausted, or auto-collection
            # is not enabled for this invoice, this field will be `null`.
            sig { returns(T.nilable(Time)) }
            attr_accessor :next_attempt_at

            # Number of auto-collection payment attempts.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :num_attempts

            # If Orb has ever attempted payment auto-collection for this invoice, this field
            # will reflect when that attempt occurred. In conjunction with `next_attempt_at`,
            # this can be used to tell whether the invoice is currently in dunning (that is,
            # `previously_attempted_at` is non-null, and `next_attempt_at` is non-null), or if
            # dunning has been exhausted (`previously_attempted_at` is non-null, but
            # `next_attempt_at` is null).
            sig { returns(T.nilable(Time)) }
            attr_accessor :previously_attempted_at

            sig do
              params(
                enabled: T.nilable(T::Boolean),
                next_attempt_at: T.nilable(Time),
                num_attempts: T.nilable(Integer),
                previously_attempted_at: T.nilable(Time)
              ).returns(T.attached_class)
            end
            def self.new(
              # True only if auto-collection is enabled for this invoice.
              enabled:,
              # If the invoice is scheduled for auto-collection, this field will reflect when
              # the next attempt will occur. If dunning has been exhausted, or auto-collection
              # is not enabled for this invoice, this field will be `null`.
              next_attempt_at:,
              # Number of auto-collection payment attempts.
              num_attempts:,
              # If Orb has ever attempted payment auto-collection for this invoice, this field
              # will reflect when that attempt occurred. In conjunction with `next_attempt_at`,
              # this can be used to tell whether the invoice is currently in dunning (that is,
              # `previously_attempted_at` is non-null, and `next_attempt_at` is non-null), or if
              # dunning has been exhausted (`previously_attempted_at` is non-null, but
              # `next_attempt_at` is null).
              previously_attempted_at:
            )
            end

            sig do
              override.returns(
                {
                  enabled: T.nilable(T::Boolean),
                  next_attempt_at: T.nilable(Time),
                  num_attempts: T.nilable(Integer),
                  previously_attempted_at: T.nilable(Time)
                }
              )
            end
            def to_hash
            end
          end

          class CreditNote < Orb::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CreditNote,
                  Orb::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :id

            sig { returns(String) }
            attr_accessor :credit_note_number

            # An optional memo supplied on the credit note.
            sig { returns(T.nilable(String)) }
            attr_accessor :memo

            sig { returns(String) }
            attr_accessor :reason

            sig { returns(String) }
            attr_accessor :total

            sig { returns(String) }
            attr_accessor :type

            # If the credit note has a status of `void`, this gives a timestamp when the
            # credit note was voided.
            sig { returns(T.nilable(Time)) }
            attr_accessor :voided_at

            sig do
              params(
                id: String,
                credit_note_number: String,
                memo: T.nilable(String),
                reason: String,
                total: String,
                type: String,
                voided_at: T.nilable(Time)
              ).returns(T.attached_class)
            end
            def self.new(
              id:,
              credit_note_number:,
              # An optional memo supplied on the credit note.
              memo:,
              reason:,
              total:,
              type:,
              # If the credit note has a status of `void`, this gives a timestamp when the
              # credit note was voided.
              voided_at:
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  credit_note_number: String,
                  memo: T.nilable(String),
                  reason: String,
                  total: String,
                  type: String,
                  voided_at: T.nilable(Time)
                }
              )
            end
            def to_hash
            end
          end

          class CustomerBalanceTransaction < Orb::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction,
                  Orb::Internal::AnyHash
                )
              end

            # A unique id for this transaction.
            sig { returns(String) }
            attr_accessor :id

            sig do
              returns(
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol
              )
            end
            attr_accessor :action

            # The value of the amount changed in the transaction.
            sig { returns(String) }
            attr_accessor :amount

            # The creation time of this transaction.
            sig { returns(Time) }
            attr_accessor :created_at

            sig { returns(T.nilable(Orb::CreditNoteTiny)) }
            attr_reader :credit_note

            sig do
              params(credit_note: T.nilable(Orb::CreditNoteTiny::OrHash)).void
            end
            attr_writer :credit_note

            # An optional description provided for manual customer balance adjustments.
            sig { returns(T.nilable(String)) }
            attr_accessor :description

            # The new value of the customer's balance prior to the transaction, in the
            # customer's currency.
            sig { returns(String) }
            attr_accessor :ending_balance

            sig { returns(T.nilable(Orb::InvoiceTiny)) }
            attr_reader :invoice

            sig { params(invoice: T.nilable(Orb::InvoiceTiny::OrHash)).void }
            attr_writer :invoice

            # The original value of the customer's balance prior to the transaction, in the
            # customer's currency.
            sig { returns(String) }
            attr_accessor :starting_balance

            sig do
              returns(
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                id: String,
                action:
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::OrSymbol,
                amount: String,
                created_at: Time,
                credit_note: T.nilable(Orb::CreditNoteTiny::OrHash),
                description: T.nilable(String),
                ending_balance: String,
                invoice: T.nilable(Orb::InvoiceTiny::OrHash),
                starting_balance: String,
                type:
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # A unique id for this transaction.
              id:,
              action:,
              # The value of the amount changed in the transaction.
              amount:,
              # The creation time of this transaction.
              created_at:,
              credit_note:,
              # An optional description provided for manual customer balance adjustments.
              description:,
              # The new value of the customer's balance prior to the transaction, in the
              # customer's currency.
              ending_balance:,
              invoice:,
              # The original value of the customer's balance prior to the transaction, in the
              # customer's currency.
              starting_balance:,
              type:
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  action:
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol,
                  amount: String,
                  created_at: Time,
                  credit_note: T.nilable(Orb::CreditNoteTiny),
                  description: T.nilable(String),
                  ending_balance: String,
                  invoice: T.nilable(Orb::InvoiceTiny),
                  starting_balance: String,
                  type:
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Action
              extend Orb::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              APPLIED_TO_INVOICE =
                T.let(
                  :applied_to_invoice,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol
                )
              MANUAL_ADJUSTMENT =
                T.let(
                  :manual_adjustment,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol
                )
              PRORATED_REFUND =
                T.let(
                  :prorated_refund,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol
                )
              REVERT_PRORATED_REFUND =
                T.let(
                  :revert_prorated_refund,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol
                )
              RETURN_FROM_VOIDING =
                T.let(
                  :return_from_voiding,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol
                )
              CREDIT_NOTE_APPLIED =
                T.let(
                  :credit_note_applied,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol
                )
              CREDIT_NOTE_VOIDED =
                T.let(
                  :credit_note_voided,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol
                )
              OVERPAYMENT_REFUND =
                T.let(
                  :overpayment_refund,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol
                )
              EXTERNAL_PAYMENT =
                T.let(
                  :external_payment,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol
                )
              SMALL_INVOICE_CARRYOVER =
                T.let(
                  :small_invoice_carryover,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol
                )
              PREPAID_COMMIT_CANCEL =
                T.let(
                  :prepaid_commit_cancel,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Action::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            module Type
              extend Orb::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              INCREMENT =
                T.let(
                  :increment,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Type::TaggedSymbol
                )
              DECREMENT =
                T.let(
                  :decrement,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::CustomerBalanceTransaction::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          module InvoiceSource
            extend Orb::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::InvoiceSource
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SUBSCRIPTION =
              T.let(
                :subscription,
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::InvoiceSource::TaggedSymbol
              )
            PARTIAL =
              T.let(
                :partial,
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::InvoiceSource::TaggedSymbol
              )
            ONE_OFF =
              T.let(
                :one_off,
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::InvoiceSource::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::InvoiceSource::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class PaymentAttempt < Orb::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::PaymentAttempt,
                  Orb::Internal::AnyHash
                )
              end

            # The ID of the payment attempt.
            sig { returns(String) }
            attr_accessor :id

            # The amount of the payment attempt.
            sig { returns(String) }
            attr_accessor :amount

            # The time at which the payment attempt was created.
            sig { returns(Time) }
            attr_accessor :created_at

            # The payment provider that attempted to collect the payment.
            sig do
              returns(
                T.nilable(
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::PaymentAttempt::PaymentProvider::TaggedSymbol
                )
              )
            end
            attr_accessor :payment_provider

            # The ID of the payment attempt in the payment provider.
            sig { returns(T.nilable(String)) }
            attr_accessor :payment_provider_id

            # URL to the downloadable PDF version of the receipt. This field will be `null`
            # for payment attempts that did not succeed.
            sig { returns(T.nilable(String)) }
            attr_accessor :receipt_pdf

            # Whether the payment attempt succeeded.
            sig { returns(T::Boolean) }
            attr_accessor :succeeded

            sig do
              params(
                id: String,
                amount: String,
                created_at: Time,
                payment_provider:
                  T.nilable(
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::PaymentAttempt::PaymentProvider::OrSymbol
                  ),
                payment_provider_id: T.nilable(String),
                receipt_pdf: T.nilable(String),
                succeeded: T::Boolean
              ).returns(T.attached_class)
            end
            def self.new(
              # The ID of the payment attempt.
              id:,
              # The amount of the payment attempt.
              amount:,
              # The time at which the payment attempt was created.
              created_at:,
              # The payment provider that attempted to collect the payment.
              payment_provider:,
              # The ID of the payment attempt in the payment provider.
              payment_provider_id:,
              # URL to the downloadable PDF version of the receipt. This field will be `null`
              # for payment attempts that did not succeed.
              receipt_pdf:,
              # Whether the payment attempt succeeded.
              succeeded:
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  amount: String,
                  created_at: Time,
                  payment_provider:
                    T.nilable(
                      Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::PaymentAttempt::PaymentProvider::TaggedSymbol
                    ),
                  payment_provider_id: T.nilable(String),
                  receipt_pdf: T.nilable(String),
                  succeeded: T::Boolean
                }
              )
            end
            def to_hash
            end

            # The payment provider that attempted to collect the payment.
            module PaymentProvider
              extend Orb::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::PaymentAttempt::PaymentProvider
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              STRIPE =
                T.let(
                  :stripe,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::PaymentAttempt::PaymentProvider::TaggedSymbol
                )
              ADYEN =
                T.let(
                  :adyen,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::PaymentAttempt::PaymentProvider::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::PaymentAttempt::PaymentProvider::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          module Status
            extend Orb::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ISSUED =
              T.let(
                :issued,
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::Status::TaggedSymbol
              )
            PAID =
              T.let(
                :paid,
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::Status::TaggedSymbol
              )
            SYNCED =
              T.let(
                :synced,
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::Status::TaggedSymbol
              )
            VOID =
              T.let(
                :void,
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::Status::TaggedSymbol
              )
            DRAFT =
              T.let(
                :draft,
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Invoice::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        # The serialization style this payload was rendered in, as configured on the
        # endpoint.
        module PayloadStyle
          extend Orb::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::PayloadStyle
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          EXPANDED =
            T.let(
              :expanded,
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent::PayloadStyle::TaggedSymbol
            )
          STANDARD =
            T.let(
              :standard,
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent::PayloadStyle::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::PayloadStyle::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Properties < Orb::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties,
                Orb::Internal::AnyHash
              )
            end

          # `due_date` is an ISO-8601 string rather than a datetime: the untyped message
          # called `.isoformat()` on it, so it keeps microseconds where the webhook JSON
          # provider would have truncated them.
          sig do
            returns(
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes
            )
          end
          attr_reader :previous_attributes

          sig do
            params(
              previous_attributes:
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::OrHash
            ).void
          end
          attr_writer :previous_attributes

          sig do
            params(
              previous_attributes:
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # `due_date` is an ISO-8601 string rather than a datetime: the untyped message
            # called `.isoformat()` on it, so it keeps microseconds where the webhook JSON
            # provider would have truncated them.
            previous_attributes:
          )
          end

          sig do
            override.returns(
              {
                previous_attributes:
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes
              }
            )
          end
          def to_hash
          end

          class PreviousAttributes < Orb::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes,
                  Orb::Internal::AnyHash
                )
              end

            sig { returns(T.nilable(String)) }
            attr_accessor :amount_due

            sig do
              returns(T.nilable(T::Array[Orb::InvoiceLevelDiscount::Variants]))
            end
            attr_accessor :discounts

            sig { returns(T.nilable(String)) }
            attr_accessor :due_date

            sig do
              returns(
                T.nilable(
                  T::Array[
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem
                  ]
                )
              )
            end
            attr_accessor :line_items

            sig { returns(T.nilable(Orb::Maximum)) }
            attr_reader :maximum

            sig { params(maximum: T.nilable(Orb::Maximum::OrHash)).void }
            attr_writer :maximum

            sig { returns(T.nilable(T::Hash[Symbol, String])) }
            attr_accessor :metadata

            sig { returns(T.nilable(Orb::Minimum)) }
            attr_reader :minimum

            sig { params(minimum: T.nilable(Orb::Minimum::OrHash)).void }
            attr_writer :minimum

            sig { returns(T.nilable(Integer)) }
            attr_accessor :net_terms

            sig { returns(T.nilable(String)) }
            attr_accessor :subtotal

            sig { returns(T.nilable(String)) }
            attr_accessor :total

            # `due_date` is an ISO-8601 string rather than a datetime: the untyped message
            # called `.isoformat()` on it, so it keeps microseconds where the webhook JSON
            # provider would have truncated them.
            sig do
              params(
                amount_due: T.nilable(String),
                discounts:
                  T.nilable(
                    T::Array[
                      T.any(
                        Orb::PercentageDiscount::OrHash,
                        Orb::AmountDiscount::OrHash,
                        Orb::TrialDiscount::OrHash,
                        Orb::InvoiceLevelDiscount::TieredPercentage::OrHash
                      )
                    ]
                  ),
                due_date: T.nilable(String),
                line_items:
                  T.nilable(
                    T::Array[
                      Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::OrHash
                    ]
                  ),
                maximum: T.nilable(Orb::Maximum::OrHash),
                metadata: T.nilable(T::Hash[Symbol, String]),
                minimum: T.nilable(Orb::Minimum::OrHash),
                net_terms: T.nilable(Integer),
                subtotal: T.nilable(String),
                total: T.nilable(String)
              ).returns(T.attached_class)
            end
            def self.new(
              amount_due: nil,
              discounts: nil,
              due_date: nil,
              line_items: nil,
              maximum: nil,
              metadata: nil,
              minimum: nil,
              net_terms: nil,
              subtotal: nil,
              total: nil
            )
            end

            sig do
              override.returns(
                {
                  amount_due: T.nilable(String),
                  discounts:
                    T.nilable(T::Array[Orb::InvoiceLevelDiscount::Variants]),
                  due_date: T.nilable(String),
                  line_items:
                    T.nilable(
                      T::Array[
                        Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem
                      ]
                    ),
                  maximum: T.nilable(Orb::Maximum),
                  metadata: T.nilable(T::Hash[Symbol, String]),
                  minimum: T.nilable(Orb::Minimum),
                  net_terms: T.nilable(Integer),
                  subtotal: T.nilable(String),
                  total: T.nilable(String)
                }
              )
            end
            def to_hash
            end

            class LineItem < Orb::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem,
                    Orb::Internal::AnyHash
                  )
                end

              # A unique ID for this line item.
              sig { returns(String) }
              attr_accessor :id

              # The line amount after any adjustments and before overage conversion, credits and
              # partial invoicing. Unlike `subtotal` and `amount`, this is not rounded to the
              # currency's precision, so it matches the `adjusted_subtotal` in data exports. To
              # find the effect of adjustments, use `adjustments` rather than the difference
              # between `subtotal` and `adjusted_subtotal`. Each adjustment amount is rounded to
              # the currency's precision, so a sub-cent adjustment can show as zero.
              sig { returns(String) }
              attr_accessor :adjusted_subtotal

              # All adjustments applied to the line item in the order they were applied based on
              # invoice calculations (ie. usage discounts -> amount discounts -> percentage
              # discounts -> minimums -> maximums).
              sig do
                returns(
                  T::Array[
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::Variants
                  ]
                )
              end
              attr_accessor :adjustments

              # The final amount for a line item after all adjustments and pre paid credits have
              # been applied.
              sig { returns(String) }
              attr_accessor :amount

              # The number of prepaid credits applied.
              sig { returns(String) }
              attr_accessor :credits_applied

              # The end date of the range of time applied for this line item's price.
              sig { returns(Time) }
              attr_accessor :end_date

              # An additional filter that was used to calculate the usage for this line item.
              sig { returns(T.nilable(String)) }
              attr_accessor :filter

              # [DEPRECATED] For configured prices that are split by a grouping key, this will
              # be populated with the key and a value. The `amount` and `subtotal` will be the
              # values for this particular grouping.
              sig { returns(T.nilable(String)) }
              attr_accessor :grouping

              # The name of the price associated with this line item.
              sig { returns(String) }
              attr_accessor :name

              # Any amount applied from a partial invoice
              sig { returns(String) }
              attr_accessor :partially_invoiced_amount

              # The Price resource represents a price that can be billed on a subscription,
              # resulting in a charge on an invoice in the form of an invoice line item. Prices
              # take a quantity and determine an amount to bill.
              #
              # Orb supports a few different pricing models out of the box. Each of these models
              # is serialized differently in a given Price object. The model_type field
              # determines the key for the configuration object that is present.
              #
              # For more on the types of prices, see
              # [the core concepts documentation](/core-concepts#plan-and-price)
              sig { returns(Orb::Price::Variants) }
              attr_accessor :price

              # Either the fixed fee quantity or the usage during the service period.
              sig { returns(Float) }
              attr_accessor :quantity

              # The start date of the range of time applied for this line item's price.
              sig { returns(Time) }
              attr_accessor :start_date

              # For complex pricing structures, the line item can be broken down further in
              # `sub_line_items`.
              sig do
                returns(
                  T::Array[
                    Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::SubLineItem::Variants
                  ]
                )
              end
              attr_accessor :sub_line_items

              # The line amount before any adjustments, rounded to the invoicing currency's
              # precision.
              sig { returns(String) }
              attr_accessor :subtotal

              # An array of tax rates and their incurred tax amounts. Empty if no tax
              # integration is configured.
              sig { returns(T::Array[Orb::TaxAmount]) }
              attr_accessor :tax_amounts

              # A list of customer ids that were used to calculate the usage for this line item.
              sig { returns(T.nilable(T::Array[String])) }
              attr_accessor :usage_customer_ids

              sig do
                params(
                  id: String,
                  adjusted_subtotal: String,
                  adjustments:
                    T::Array[
                      T.any(
                        Orb::MonetaryUsageDiscountAdjustment::OrHash,
                        Orb::MonetaryAmountDiscountAdjustment::OrHash,
                        Orb::MonetaryPercentageDiscountAdjustment::OrHash,
                        Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::OrHash,
                        Orb::MonetaryMinimumAdjustment::OrHash,
                        Orb::MonetaryMaximumAdjustment::OrHash
                      )
                    ],
                  amount: String,
                  credits_applied: String,
                  end_date: Time,
                  filter: T.nilable(String),
                  grouping: T.nilable(String),
                  name: String,
                  partially_invoiced_amount: String,
                  price:
                    T.any(
                      Orb::Price::Unit::OrHash,
                      Orb::Price::Tiered::OrHash,
                      Orb::Price::Bulk::OrHash,
                      Orb::Price::BulkWithFilters::OrHash,
                      Orb::Price::Package::OrHash,
                      Orb::Price::Matrix::OrHash,
                      Orb::Price::ThresholdTotalAmount::OrHash,
                      Orb::Price::TieredPackage::OrHash,
                      Orb::Price::TieredWithMinimum::OrHash,
                      Orb::Price::GroupedTiered::OrHash,
                      Orb::Price::GroupedTieredMatrix::OrHash,
                      Orb::Price::TieredPackageWithMinimum::OrHash,
                      Orb::Price::PackageWithAllocation::OrHash,
                      Orb::Price::UnitWithPercent::OrHash,
                      Orb::Price::MatrixWithAllocation::OrHash,
                      Orb::Price::TieredMatrixWithAllocation::OrHash,
                      Orb::Price::MatrixWithThresholdDiscounts::OrHash,
                      Orb::Price::TieredWithProration::OrHash,
                      Orb::Price::UnitWithProration::OrHash,
                      Orb::Price::GroupedAllocation::OrHash,
                      Orb::Price::BulkWithProration::OrHash,
                      Orb::Price::GroupedWithProratedMinimum::OrHash,
                      Orb::Price::GroupedWithMeteredMinimum::OrHash,
                      Orb::Price::GroupedWithMinMaxThresholds::OrHash,
                      Orb::Price::MatrixWithDisplayName::OrHash,
                      Orb::Price::GroupedTieredPackage::OrHash,
                      Orb::Price::MaxGroupTieredPackage::OrHash,
                      Orb::Price::ScalableMatrixWithUnitPricing::OrHash,
                      Orb::Price::ScalableMatrixWithTieredPricing::OrHash,
                      Orb::Price::CumulativeGroupedBulk::OrHash,
                      Orb::Price::CumulativeGroupedAllocation::OrHash,
                      Orb::Price::DailyCreditAllowance::OrHash,
                      Orb::Price::MeteredAllowance::OrHash,
                      Orb::Price::MinimumComposite::OrHash,
                      Orb::Price::Percent::OrHash,
                      Orb::Price::EventOutput::OrHash,
                      Orb::Price::UnitWithMultiplier::OrHash
                    ),
                  quantity: Float,
                  start_date: Time,
                  sub_line_items:
                    T::Array[
                      T.any(
                        Orb::MatrixSubLineItem::OrHash,
                        Orb::TierSubLineItem::OrHash,
                        Orb::OtherSubLineItem::OrHash
                      )
                    ],
                  subtotal: String,
                  tax_amounts: T::Array[Orb::TaxAmount::OrHash],
                  usage_customer_ids: T.nilable(T::Array[String])
                ).returns(T.attached_class)
              end
              def self.new(
                # A unique ID for this line item.
                id:,
                # The line amount after any adjustments and before overage conversion, credits and
                # partial invoicing. Unlike `subtotal` and `amount`, this is not rounded to the
                # currency's precision, so it matches the `adjusted_subtotal` in data exports. To
                # find the effect of adjustments, use `adjustments` rather than the difference
                # between `subtotal` and `adjusted_subtotal`. Each adjustment amount is rounded to
                # the currency's precision, so a sub-cent adjustment can show as zero.
                adjusted_subtotal:,
                # All adjustments applied to the line item in the order they were applied based on
                # invoice calculations (ie. usage discounts -> amount discounts -> percentage
                # discounts -> minimums -> maximums).
                adjustments:,
                # The final amount for a line item after all adjustments and pre paid credits have
                # been applied.
                amount:,
                # The number of prepaid credits applied.
                credits_applied:,
                # The end date of the range of time applied for this line item's price.
                end_date:,
                # An additional filter that was used to calculate the usage for this line item.
                filter:,
                # [DEPRECATED] For configured prices that are split by a grouping key, this will
                # be populated with the key and a value. The `amount` and `subtotal` will be the
                # values for this particular grouping.
                grouping:,
                # The name of the price associated with this line item.
                name:,
                # Any amount applied from a partial invoice
                partially_invoiced_amount:,
                # The Price resource represents a price that can be billed on a subscription,
                # resulting in a charge on an invoice in the form of an invoice line item. Prices
                # take a quantity and determine an amount to bill.
                #
                # Orb supports a few different pricing models out of the box. Each of these models
                # is serialized differently in a given Price object. The model_type field
                # determines the key for the configuration object that is present.
                #
                # For more on the types of prices, see
                # [the core concepts documentation](/core-concepts#plan-and-price)
                price:,
                # Either the fixed fee quantity or the usage during the service period.
                quantity:,
                # The start date of the range of time applied for this line item's price.
                start_date:,
                # For complex pricing structures, the line item can be broken down further in
                # `sub_line_items`.
                sub_line_items:,
                # The line amount before any adjustments, rounded to the invoicing currency's
                # precision.
                subtotal:,
                # An array of tax rates and their incurred tax amounts. Empty if no tax
                # integration is configured.
                tax_amounts:,
                # A list of customer ids that were used to calculate the usage for this line item.
                usage_customer_ids:
              )
              end

              sig do
                override.returns(
                  {
                    id: String,
                    adjusted_subtotal: String,
                    adjustments:
                      T::Array[
                        Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::Variants
                      ],
                    amount: String,
                    credits_applied: String,
                    end_date: Time,
                    filter: T.nilable(String),
                    grouping: T.nilable(String),
                    name: String,
                    partially_invoiced_amount: String,
                    price: Orb::Price::Variants,
                    quantity: Float,
                    start_date: Time,
                    sub_line_items:
                      T::Array[
                        Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::SubLineItem::Variants
                      ],
                    subtotal: String,
                    tax_amounts: T::Array[Orb::TaxAmount],
                    usage_customer_ids: T.nilable(T::Array[String])
                  }
                )
              end
              def to_hash
              end

              module Adjustment
                extend Orb::Internal::Type::Union

                Variants =
                  T.type_alias do
                    T.any(
                      Orb::MonetaryUsageDiscountAdjustment,
                      Orb::MonetaryAmountDiscountAdjustment,
                      Orb::MonetaryPercentageDiscountAdjustment,
                      Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount,
                      Orb::MonetaryMinimumAdjustment,
                      Orb::MonetaryMaximumAdjustment
                    )
                  end

                class TieredPercentageDiscount < Orb::Internal::Type::BaseModel
                  OrHash =
                    T.type_alias do
                      T.any(
                        Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount,
                        Orb::Internal::AnyHash
                      )
                    end

                  sig { returns(String) }
                  attr_accessor :id

                  sig { returns(Symbol) }
                  attr_accessor :adjustment_type

                  # The value applied by an adjustment.
                  sig { returns(String) }
                  attr_accessor :amount

                  # The price IDs that this adjustment applies to.
                  sig { returns(T::Array[String]) }
                  attr_accessor :applies_to_price_ids

                  # The filters that determine which prices to apply this adjustment to.
                  sig do
                    returns(
                      T::Array[
                        Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter
                      ]
                    )
                  end
                  attr_accessor :filters

                  # True for adjustments that apply to an entire invoice, false for adjustments that
                  # apply to only one price.
                  sig { returns(T::Boolean) }
                  attr_accessor :is_invoice_level

                  # The reason for the adjustment.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :reason

                  # The adjustment id this adjustment replaces. This adjustment will take the place
                  # of the replaced adjustment in plan version migrations.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :replaces_adjustment_id

                  # The ordered, contiguous bands of cumulative eligible spend, each discounted at
                  # its own percentage (progressive fill-a-tier), applied to the prices this
                  # adjustment covers in a given billing period.
                  sig do
                    returns(
                      T::Array[
                        Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Tier
                      ]
                    )
                  end
                  attr_accessor :tiers

                  sig do
                    params(
                      id: String,
                      amount: String,
                      applies_to_price_ids: T::Array[String],
                      filters:
                        T::Array[
                          Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::OrHash
                        ],
                      is_invoice_level: T::Boolean,
                      reason: T.nilable(String),
                      replaces_adjustment_id: T.nilable(String),
                      tiers:
                        T::Array[
                          Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Tier::OrHash
                        ],
                      adjustment_type: Symbol
                    ).returns(T.attached_class)
                  end
                  def self.new(
                    id:,
                    # The value applied by an adjustment.
                    amount:,
                    # The price IDs that this adjustment applies to.
                    applies_to_price_ids:,
                    # The filters that determine which prices to apply this adjustment to.
                    filters:,
                    # True for adjustments that apply to an entire invoice, false for adjustments that
                    # apply to only one price.
                    is_invoice_level:,
                    # The reason for the adjustment.
                    reason:,
                    # The adjustment id this adjustment replaces. This adjustment will take the place
                    # of the replaced adjustment in plan version migrations.
                    replaces_adjustment_id:,
                    # The ordered, contiguous bands of cumulative eligible spend, each discounted at
                    # its own percentage (progressive fill-a-tier), applied to the prices this
                    # adjustment covers in a given billing period.
                    tiers:,
                    adjustment_type: :tiered_percentage_discount
                  )
                  end

                  sig do
                    override.returns(
                      {
                        id: String,
                        adjustment_type: Symbol,
                        amount: String,
                        applies_to_price_ids: T::Array[String],
                        filters:
                          T::Array[
                            Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter
                          ],
                        is_invoice_level: T::Boolean,
                        reason: T.nilable(String),
                        replaces_adjustment_id: T.nilable(String),
                        tiers:
                          T::Array[
                            Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Tier
                          ]
                      }
                    )
                  end
                  def to_hash
                  end

                  class Filter < Orb::Internal::Type::BaseModel
                    OrHash =
                      T.type_alias do
                        T.any(
                          Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter,
                          Orb::Internal::AnyHash
                        )
                      end

                    # The property of the price to filter on.
                    sig do
                      returns(
                        Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Field::TaggedSymbol
                      )
                    end
                    attr_accessor :field

                    # Should prices that match the filter be included or excluded.
                    sig do
                      returns(
                        Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Operator::TaggedSymbol
                      )
                    end
                    attr_accessor :operator

                    # The IDs or values that match this filter.
                    sig { returns(T::Array[String]) }
                    attr_accessor :values

                    sig do
                      params(
                        field:
                          Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Field::OrSymbol,
                        operator:
                          Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Operator::OrSymbol,
                        values: T::Array[String]
                      ).returns(T.attached_class)
                    end
                    def self.new(
                      # The property of the price to filter on.
                      field:,
                      # Should prices that match the filter be included or excluded.
                      operator:,
                      # The IDs or values that match this filter.
                      values:
                    )
                    end

                    sig do
                      override.returns(
                        {
                          field:
                            Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Field::TaggedSymbol,
                          operator:
                            Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Operator::TaggedSymbol,
                          values: T::Array[String]
                        }
                      )
                    end
                    def to_hash
                    end

                    # The property of the price to filter on.
                    module Field
                      extend Orb::Internal::Type::Enum

                      TaggedSymbol =
                        T.type_alias do
                          T.all(
                            Symbol,
                            Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Field
                          )
                        end
                      OrSymbol = T.type_alias { T.any(Symbol, String) }

                      PRICE_ID =
                        T.let(
                          :price_id,
                          Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Field::TaggedSymbol
                        )
                      ITEM_ID =
                        T.let(
                          :item_id,
                          Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Field::TaggedSymbol
                        )
                      PRICE_TYPE =
                        T.let(
                          :price_type,
                          Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Field::TaggedSymbol
                        )
                      CURRENCY =
                        T.let(
                          :currency,
                          Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Field::TaggedSymbol
                        )
                      PRICING_UNIT_ID =
                        T.let(
                          :pricing_unit_id,
                          Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Field::TaggedSymbol
                        )

                      sig do
                        override.returns(
                          T::Array[
                            Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Field::TaggedSymbol
                          ]
                        )
                      end
                      def self.values
                      end
                    end

                    # Should prices that match the filter be included or excluded.
                    module Operator
                      extend Orb::Internal::Type::Enum

                      TaggedSymbol =
                        T.type_alias do
                          T.all(
                            Symbol,
                            Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Operator
                          )
                        end
                      OrSymbol = T.type_alias { T.any(Symbol, String) }

                      INCLUDES =
                        T.let(
                          :includes,
                          Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Operator::TaggedSymbol
                        )
                      EXCLUDES =
                        T.let(
                          :excludes,
                          Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Operator::TaggedSymbol
                        )

                      sig do
                        override.returns(
                          T::Array[
                            Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Filter::Operator::TaggedSymbol
                          ]
                        )
                      end
                      def self.values
                      end
                    end
                  end

                  class Tier < Orb::Internal::Type::BaseModel
                    OrHash =
                      T.type_alias do
                        T.any(
                          Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::TieredPercentageDiscount::Tier,
                          Orb::Internal::AnyHash
                        )
                      end

                    # Exclusive lower bound of cumulative spend for this tier.
                    sig { returns(Float) }
                    attr_accessor :lower_bound

                    # The percentage (between 0 and 1) discounted from spend that falls within this
                    # tier.
                    sig { returns(Float) }
                    attr_accessor :percentage

                    # Inclusive upper bound of cumulative spend for this tier; null for the final
                    # open-ended tier.
                    sig { returns(T.nilable(Float)) }
                    attr_accessor :upper_bound

                    # One band of a tiered percentage discount. Bounds are denominated in the
                    # discount's currency. `lower_bound` is the exclusive start of the band and
                    # `upper_bound` is the inclusive end; `upper_bound` is null only for the
                    # open-ended final tier.
                    sig do
                      params(
                        lower_bound: Float,
                        percentage: Float,
                        upper_bound: T.nilable(Float)
                      ).returns(T.attached_class)
                    end
                    def self.new(
                      # Exclusive lower bound of cumulative spend for this tier.
                      lower_bound:,
                      # The percentage (between 0 and 1) discounted from spend that falls within this
                      # tier.
                      percentage:,
                      # Inclusive upper bound of cumulative spend for this tier; null for the final
                      # open-ended tier.
                      upper_bound: nil
                    )
                    end

                    sig do
                      override.returns(
                        {
                          lower_bound: Float,
                          percentage: Float,
                          upper_bound: T.nilable(Float)
                        }
                      )
                    end
                    def to_hash
                    end
                  end
                end

                sig do
                  override.returns(
                    T::Array[
                      Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::Adjustment::Variants
                    ]
                  )
                end
                def self.variants
                end
              end

              module SubLineItem
                extend Orb::Internal::Type::Union

                Variants =
                  T.type_alias do
                    T.any(
                      Orb::MatrixSubLineItem,
                      Orb::TierSubLineItem,
                      Orb::OtherSubLineItem
                    )
                  end

                sig do
                  override.returns(
                    T::Array[
                      Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Properties::PreviousAttributes::LineItem::SubLineItem::Variants
                    ]
                  )
                end
                def self.variants
                end
              end
            end
          end
        end

        # The event this payload describes.
        module Type
          extend Orb::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          INVOICE_EDITED =
            T.let(
              :"invoice.edited",
              Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Orb::Webhooks::InvoiceEditedStandardWebhookEvent::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
