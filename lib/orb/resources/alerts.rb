# frozen_string_literal: true

module Orb
  module Resources
    # [Alerts within Orb](/product-catalog/configuring-alerts) monitor spending,
    # usage, or credit balance and trigger webhooks when a threshold is exceeded.
    #
    # Alerts created through the API can be scoped to either customers or
    # subscriptions.
    class Alerts
      # This endpoint retrieves an alert by its ID.
      #
      # @overload retrieve(alert_id, request_options: {})
      #
      # @param alert_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Alert]
      #
      # @see Orb::Models::AlertRetrieveParams
      def retrieve(alert_id, params = {})
        @client.request(
          method: :get,
          path: ["alerts/%1$s", alert_id],
          model: Orb::Alert,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::AlertUpdateParams} for more details.
      #
      # This endpoint updates the thresholds of an alert. On cost alerts it also updates
      # `price_filters`, and on subscription-scoped grouped cost alerts
      # `threshold_overrides`; omitting either leaves it unchanged, and an empty list
      # clears it.
      #
      # @overload update(alert_configuration_id, thresholds:, price_filters: nil, threshold_overrides: nil, request_options: {})
      #
      # @param alert_configuration_id [String]
      #
      # @param thresholds [Array<Orb::Models::Threshold>] The thresholds that define the values at which the alert will be triggered.
      #
      # @param price_filters [Array<Orb::Models::AlertUpdateParams::PriceFilter>, nil] Replaces the price filters on the alert; an empty list clears them. Only applica
      #
      # @param threshold_overrides [Array<Orb::Models::AlertUpdateParams::ThresholdOverride>, nil] Replaces the per-group threshold overrides on a grouped cost alert; an empty lis
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Alert]
      #
      # @see Orb::Models::AlertUpdateParams
      def update(alert_configuration_id, params)
        parsed, options = Orb::AlertUpdateParams.dump_request(params)
        @client.request(
          method: :put,
          path: ["alerts/%1$s", alert_configuration_id],
          body: parsed,
          model: Orb::Alert,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::AlertListParams} for more details.
      #
      # This endpoint returns a list of alerts within Orb.
      #
      # The request must specify one of `customer_id`, `external_customer_id`, or
      # `subscription_id`.
      #
      # If querying by subscription_id, the endpoint will return the subscription level
      # alerts as well as the plan level alerts associated with the subscription.
      #
      # The list of alerts is ordered starting from the most recently created alert.
      # This endpoint follows Orb's
      # [standardized pagination format](/api-reference/pagination).
      #
      # @overload list(created_at_gt: nil, created_at_gte: nil, created_at_lt: nil, created_at_lte: nil, cursor: nil, customer_id: nil, external_customer_id: nil, limit: nil, subscription_id: nil, request_options: {})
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
      # @param customer_id [String, nil] Fetch alerts scoped to this customer_id
      #
      # @param external_customer_id [String, nil] Fetch alerts scoped to this external_customer_id
      #
      # @param limit [Integer] The number of items to fetch. Defaults to 20.
      #
      # @param subscription_id [String, nil] Fetch alerts scoped to this subscription_id
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Internal::Page<Orb::Models::Alert>]
      #
      # @see Orb::Models::AlertListParams
      def list(params = {})
        parsed, options = Orb::AlertListParams.dump_request(params)
        query = Orb::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "alerts",
          query: query.transform_keys(
            created_at_gt: "created_at[gt]",
            created_at_gte: "created_at[gte]",
            created_at_lt: "created_at[lt]",
            created_at_lte: "created_at[lte]"
          ),
          page: Orb::Internal::Page,
          model: Orb::Alert,
          options: options
        )
      end

      # This endpoint deletes a subscription or customer-scoped alert. The alert is
      # soft-deleted: it stops firing immediately and no longer appears in fetch or list
      # responses, while the underlying record is retained internally for audit.
      #
      # Plan-level alerts cannot be deleted via the API — disable them instead
      # (`POST /v1/alerts/{alert_configuration_id}/disable`). Their removal would need
      # to be unwound from every subscription the alert was propagated to, which isn't
      # supported yet.
      #
      # @overload delete(alert_configuration_id, request_options: {})
      #
      # @param alert_configuration_id [String]
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Orb::Models::AlertDeleteParams
      def delete(alert_configuration_id, params = {})
        @client.request(
          method: :delete,
          path: ["alerts/%1$s", alert_configuration_id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # This endpoint creates a new alert to monitor a customer's credit balance. There
      # are three types of alerts that can be scoped to customers:
      # `credit_balance_depleted`, `credit_balance_dropped`, and
      # `credit_balance_recovered`. Customers can have a maximum of one of each type of
      # alert per [credit balance currency](/product-catalog/prepurchase).
      # `credit_balance_dropped` alerts require a list of thresholds to be provided
      # while `credit_balance_depleted` and `credit_balance_recovered` alerts do not
      # require thresholds.
      #
      # The first credit balance alert for a customer and currency records the
      # customer's current balance, which later evaluations compare against to detect a
      # drop, depletion or recovery. By default Orb computes that balance from live
      # usage, which adds latency proportional to the customer's usage queries. Pass the
      # `Orb-Cache-Control: cache` header to use the usage Orb has already processed
      # instead. This is most useful when creating alerts for a customer you just
      # created: they have no processed usage yet, so their starting balance is their
      # credit grants, and Orb skips the usage queries. See
      # [cached usage responses](/api-reference/cached-responses).
      #
      # @overload create_for_customer(customer_id, currency:, type:, thresholds: nil, request_options: {})
      #
      # @param customer_id [String]
      #
      # @param currency [String] The case sensitive currency or custom pricing unit to use for this alert.
      #
      # @param type [Symbol, Orb::Models::AlertCreateForCustomerParams::Type] The type of alert to create. This must be a valid alert type.
      #
      # @param thresholds [Array<Orb::Models::Threshold>, nil] The thresholds that define the values at which the alert will be triggered.
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Alert]
      #
      # @see Orb::Models::AlertCreateForCustomerParams
      def create_for_customer(customer_id, params)
        parsed, options = Orb::AlertCreateForCustomerParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["alerts/customer_id/%1$s", customer_id],
          body: parsed,
          model: Orb::Alert,
          options: options
        )
      end

      # This endpoint creates a new alert to monitor a customer's credit balance. There
      # are three types of alerts that can be scoped to customers:
      # `credit_balance_depleted`, `credit_balance_dropped`, and
      # `credit_balance_recovered`. Customers can have a maximum of one of each type of
      # alert per [credit balance currency](/product-catalog/prepurchase).
      # `credit_balance_dropped` alerts require a list of thresholds to be provided
      # while `credit_balance_depleted` and `credit_balance_recovered` alerts do not
      # require thresholds.
      #
      # The first credit balance alert for a customer and currency records the
      # customer's current balance, which later evaluations compare against to detect a
      # drop, depletion or recovery. By default Orb computes that balance from live
      # usage, which adds latency proportional to the customer's usage queries. Pass the
      # `Orb-Cache-Control: cache` header to use the usage Orb has already processed
      # instead. This is most useful when creating alerts for a customer you just
      # created: they have no processed usage yet, so their starting balance is their
      # credit grants, and Orb skips the usage queries. See
      # [cached usage responses](/api-reference/cached-responses).
      #
      # @overload create_for_external_customer(external_customer_id, currency:, type:, thresholds: nil, request_options: {})
      #
      # @param external_customer_id [String]
      #
      # @param currency [String] The case sensitive currency or custom pricing unit to use for this alert.
      #
      # @param type [Symbol, Orb::Models::AlertCreateForExternalCustomerParams::Type] The type of alert to create. This must be a valid alert type.
      #
      # @param thresholds [Array<Orb::Models::Threshold>, nil] The thresholds that define the values at which the alert will be triggered.
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Alert]
      #
      # @see Orb::Models::AlertCreateForExternalCustomerParams
      def create_for_external_customer(external_customer_id, params)
        parsed, options = Orb::AlertCreateForExternalCustomerParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["alerts/external_customer_id/%1$s", external_customer_id],
          body: parsed,
          model: Orb::Alert,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::AlertCreateForPlanParams} for more details.
      #
      # This endpoint is used to create alerts at the plan level. Plan level alerts are
      # automatically propagated to all subscriptions associated with the plan. These
      # alerts are scoped to a specific plan version; if no version is specified, the
      # active plan version is used.
      #
      # Plan level alerts can be of three types: `usage_exceeded`, `cost_exceeded`, or
      # `spend_exceeded`. A `usage_exceeded` alert is scoped to a particular metric and
      # is triggered when the usage of that metric exceeds predefined thresholds during
      # the current billing cycle. A `cost_exceeded` alert is triggered when the total
      # amount due during the current billing cycle surpasses predefined thresholds.
      # `cost_exceeded` alerts do not include burndown of pre-purchase credits. A
      # `spend_exceeded` alert is triggered when the rated spend (the pricing subtotal,
      # before invoice-level adjustments and credits) denominated in the alert's
      # currency exceeds predefined thresholds during the current billing cycle;
      # `price_filters` can scope which prices contribute. Each plan can have one
      # `cost_exceeded` alert, one `usage_exceeded` alert per metric that is a part of
      # the plan, and up to 50 `spend_exceeded` alerts, one per combination of currency
      # and `price_filters`, so separate products can each have their own spend alert.
      #
      # @overload create_for_plan(plan_id, thresholds:, type:, currency: nil, grouping_keys: nil, metric_id: nil, plan_version: nil, price_filters: nil, request_options: {})
      #
      # @param plan_id [String]
      #
      # @param thresholds [Array<Orb::Models::Threshold>] The thresholds that define the values at which the alert will be triggered.
      #
      # @param type [Symbol, Orb::Models::AlertCreateForPlanParams::Type] The type of alert to create. This must be a valid alert type.
      #
      # @param currency [String, nil] The case sensitive currency or custom pricing unit the alert is denominated in.
      #
      # @param grouping_keys [Array<String>, nil] The property keys to group cost alerts by. Only applicable for cost_exceeded ale
      #
      # @param metric_id [String, nil] The metric to track usage for.
      #
      # @param plan_version [Integer, nil] The plan version to create alerts for. If not specified, the default will be the
      #
      # @param price_filters [Array<Orb::Models::AlertCreateForPlanParams::PriceFilter>, nil] Filters to scope which prices are included in alert evaluation. Supports filteri
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Alert]
      #
      # @see Orb::Models::AlertCreateForPlanParams
      def create_for_plan(plan_id, params)
        parsed, options = Orb::AlertCreateForPlanParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["alerts/plan_id/%1$s", plan_id],
          body: parsed,
          model: Orb::Alert,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Orb::Models::AlertCreateForSubscriptionParams} for more details.
      #
      # This endpoint is used to create alerts at the subscription level.
      #
      # Subscription level alerts can be one of three types: `usage_exceeded`,
      # `cost_exceeded`, or `spend_exceeded`. A `usage_exceeded` alert is scoped to a
      # particular metric and is triggered when the usage of that metric exceeds
      # predefined thresholds during the current billing cycle. A `cost_exceeded` alert
      # is triggered when the total amount due during the current billing cycle
      # surpasses predefined thresholds. `cost_exceeded` alerts do not include burndown
      # of pre-purchase credits. A `spend_exceeded` alert is triggered when the rated
      # spend (the pricing subtotal, before invoice-level adjustments and credits)
      # denominated in the alert's currency exceeds predefined thresholds during the
      # current billing cycle; `price_filters` can scope which prices contribute. Each
      # subscription can have one `cost_exceeded` alert, one `usage_exceeded` alert per
      # metric that is a part of the subscription, and up to 50 `spend_exceeded` alerts,
      # one per combination of currency and `price_filters`, so separate products can
      # each have their own spend alert.
      #
      # @overload create_for_subscription(subscription_id, thresholds:, type:, currency: nil, grouping_keys: nil, metric_id: nil, price_filters: nil, threshold_overrides: nil, request_options: {})
      #
      # @param subscription_id [String]
      #
      # @param thresholds [Array<Orb::Models::Threshold>] The thresholds that define the values at which the alert will be triggered.
      #
      # @param type [Symbol, Orb::Models::AlertCreateForSubscriptionParams::Type] The type of alert to create. This must be a valid alert type.
      #
      # @param currency [String, nil] The case sensitive currency or custom pricing unit the alert is denominated in.
      #
      # @param grouping_keys [Array<String>, nil] The property keys to group cost alerts by. Only applicable for cost_exceeded ale
      #
      # @param metric_id [String, nil] The metric to track usage for.
      #
      # @param price_filters [Array<Orb::Models::AlertCreateForSubscriptionParams::PriceFilter>, nil] Filters to scope which prices are included in alert evaluation. Supports filteri
      #
      # @param threshold_overrides [Array<Orb::Models::AlertCreateForSubscriptionParams::ThresholdOverride>, nil] Per-group threshold overrides. Each override maps a specific combination of grou
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Alert]
      #
      # @see Orb::Models::AlertCreateForSubscriptionParams
      def create_for_subscription(subscription_id, params)
        parsed, options = Orb::AlertCreateForSubscriptionParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["alerts/subscription_id/%1$s", subscription_id],
          body: parsed,
          model: Orb::Alert,
          options: options
        )
      end

      # This endpoint allows you to disable an alert. To disable a plan-level alert for
      # a specific subscription, you must include the `subscription_id`. The
      # `subscription_id` is not required for customer or subscription level alerts.
      #
      # @overload disable(alert_configuration_id, subscription_id: nil, request_options: {})
      #
      # @param alert_configuration_id [String]
      #
      # @param subscription_id [String, nil] Used to update the status of a plan alert scoped to this subscription_id
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Alert]
      #
      # @see Orb::Models::AlertDisableParams
      def disable(alert_configuration_id, params = {})
        parsed, options = Orb::AlertDisableParams.dump_request(params)
        query = Orb::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :post,
          path: ["alerts/%1$s/disable", alert_configuration_id],
          query: query,
          model: Orb::Alert,
          options: options
        )
      end

      # This endpoint allows you to enable an alert. To enable a plan-level alert for a
      # specific subscription, you must include the `subscription_id`. The
      # `subscription_id` is not required for customer or subscription level alerts.
      #
      # @overload enable(alert_configuration_id, subscription_id: nil, request_options: {})
      #
      # @param alert_configuration_id [String]
      #
      # @param subscription_id [String, nil] Used to update the status of a plan alert scoped to this subscription_id
      #
      # @param request_options [Orb::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Orb::Models::Alert]
      #
      # @see Orb::Models::AlertEnableParams
      def enable(alert_configuration_id, params = {})
        parsed, options = Orb::AlertEnableParams.dump_request(params)
        query = Orb::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :post,
          path: ["alerts/%1$s/enable", alert_configuration_id],
          query: query,
          model: Orb::Alert,
          options: options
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
