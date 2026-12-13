# typed: strong

module Orb
  module Resources
    # [Alerts within Orb](/product-catalog/configuring-alerts) monitor spending,
    # usage, or credit balance and trigger webhooks when a threshold is exceeded.
    #
    # Alerts created through the API can be scoped to either customers or
    # subscriptions.
    class Alerts
      # This endpoint retrieves an alert by its ID.
      sig do
        params(
          alert_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Alert)
      end
      def retrieve(alert_id, request_options: {})
      end

      # This endpoint updates the thresholds of an alert. On cost alerts it also updates
      # `price_filters`, and on subscription-scoped grouped cost alerts
      # `threshold_overrides`; omitting either leaves it unchanged, and an empty list
      # clears it.
      sig do
        params(
          alert_configuration_id: String,
          thresholds: T::Array[Orb::Threshold::OrHash],
          price_filters:
            T.nilable(T::Array[Orb::AlertUpdateParams::PriceFilter::OrHash]),
          threshold_overrides:
            T.nilable(
              T::Array[Orb::AlertUpdateParams::ThresholdOverride::OrHash]
            ),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Alert)
      end
      def update(
        alert_configuration_id,
        # The thresholds that define the values at which the alert will be triggered.
        thresholds:,
        # Replaces the price filters on the alert; an empty list clears them. Only
        # applicable to spend_exceeded alerts and to cost_exceeded alerts with
        # grouping_keys set. Alerts accept the price_id, item_id, and price_type fields
        # only. Omit to leave unchanged.
        price_filters: nil,
        # Replaces the per-group threshold overrides on a grouped cost alert; an empty
        # list clears them. Only applicable to cost alerts with grouping_keys. Omit to
        # leave unchanged.
        threshold_overrides: nil,
        request_options: {}
      )
      end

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
      sig do
        params(
          created_at_gt: T.nilable(Time),
          created_at_gte: T.nilable(Time),
          created_at_lt: T.nilable(Time),
          created_at_lte: T.nilable(Time),
          cursor: T.nilable(String),
          customer_id: T.nilable(String),
          external_customer_id: T.nilable(String),
          limit: Integer,
          subscription_id: T.nilable(String),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Internal::Page[Orb::Alert])
      end
      def list(
        created_at_gt: nil,
        created_at_gte: nil,
        created_at_lt: nil,
        created_at_lte: nil,
        # Cursor for pagination. This can be populated by the `next_cursor` value returned
        # from the initial request.
        cursor: nil,
        # Fetch alerts scoped to this customer_id
        customer_id: nil,
        # Fetch alerts scoped to this external_customer_id
        external_customer_id: nil,
        # The number of items to fetch. Defaults to 20.
        limit: nil,
        # Fetch alerts scoped to this subscription_id
        subscription_id: nil,
        request_options: {}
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
      sig do
        params(
          alert_configuration_id: String,
          request_options: Orb::RequestOptions::OrHash
        ).void
      end
      def delete(alert_configuration_id, request_options: {})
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
      sig do
        params(
          customer_id: String,
          currency: String,
          type: Orb::AlertCreateForCustomerParams::Type::OrSymbol,
          thresholds: T.nilable(T::Array[Orb::Threshold::OrHash]),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Alert)
      end
      def create_for_customer(
        customer_id,
        # The case sensitive currency or custom pricing unit to use for this alert.
        currency:,
        # The type of alert to create. This must be a valid alert type.
        type:,
        # The thresholds that define the values at which the alert will be triggered.
        thresholds: nil,
        request_options: {}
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
      sig do
        params(
          external_customer_id: String,
          currency: String,
          type: Orb::AlertCreateForExternalCustomerParams::Type::OrSymbol,
          thresholds: T.nilable(T::Array[Orb::Threshold::OrHash]),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Alert)
      end
      def create_for_external_customer(
        external_customer_id,
        # The case sensitive currency or custom pricing unit to use for this alert.
        currency:,
        # The type of alert to create. This must be a valid alert type.
        type:,
        # The thresholds that define the values at which the alert will be triggered.
        thresholds: nil,
        request_options: {}
      )
      end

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
      sig do
        params(
          plan_id: String,
          thresholds: T::Array[Orb::Threshold::OrHash],
          type: Orb::AlertCreateForPlanParams::Type::OrSymbol,
          currency: T.nilable(String),
          grouping_keys: T.nilable(T::Array[String]),
          metric_id: T.nilable(String),
          plan_version: T.nilable(Integer),
          price_filters:
            T.nilable(
              T::Array[Orb::AlertCreateForPlanParams::PriceFilter::OrHash]
            ),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Alert)
      end
      def create_for_plan(
        plan_id,
        # The thresholds that define the values at which the alert will be triggered.
        thresholds:,
        # The type of alert to create. This must be a valid alert type.
        type:,
        # The case sensitive currency or custom pricing unit the alert is denominated in.
        # Required for spend_exceeded alerts and when grouping_keys is set.
        currency: nil,
        # The property keys to group cost alerts by. Only applicable for cost_exceeded
        # alerts.
        grouping_keys: nil,
        # The metric to track usage for.
        metric_id: nil,
        # The plan version to create alerts for. If not specified, the default will be the
        # plan's active plan version.
        plan_version: nil,
        # Filters to scope which prices are included in alert evaluation. Supports
        # filtering by price_id, item_id, or price_type with includes/excludes operators.
        # Only applicable to spend_exceeded alerts and to cost_exceeded alerts with
        # grouping_keys set.
        price_filters: nil,
        request_options: {}
      )
      end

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
      sig do
        params(
          subscription_id: String,
          thresholds: T::Array[Orb::Threshold::OrHash],
          type: Orb::AlertCreateForSubscriptionParams::Type::OrSymbol,
          currency: T.nilable(String),
          grouping_keys: T.nilable(T::Array[String]),
          metric_id: T.nilable(String),
          price_filters:
            T.nilable(
              T::Array[
                Orb::AlertCreateForSubscriptionParams::PriceFilter::OrHash
              ]
            ),
          threshold_overrides:
            T.nilable(
              T::Array[
                Orb::AlertCreateForSubscriptionParams::ThresholdOverride::OrHash
              ]
            ),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Alert)
      end
      def create_for_subscription(
        subscription_id,
        # The thresholds that define the values at which the alert will be triggered.
        thresholds:,
        # The type of alert to create. This must be a valid alert type.
        type:,
        # The case sensitive currency or custom pricing unit the alert is denominated in.
        # Required for spend_exceeded alerts and when grouping_keys is set.
        currency: nil,
        # The property keys to group cost alerts by. Only applicable for cost_exceeded
        # alerts.
        grouping_keys: nil,
        # The metric to track usage for.
        metric_id: nil,
        # Filters to scope which prices are included in alert evaluation. Supports
        # filtering by price_id, item_id, or price_type with includes/excludes operators.
        # Only applicable to spend_exceeded alerts and to cost_exceeded alerts with
        # grouping_keys set.
        price_filters: nil,
        # Per-group threshold overrides. Each override maps a specific combination of
        # grouping_keys values to a list of thresholds that fully replaces the default
        # thresholds for that group. An empty thresholds list silences the group. Groups
        # without an override use the default thresholds. Only applicable when
        # grouping_keys is set.
        threshold_overrides: nil,
        request_options: {}
      )
      end

      # This endpoint allows you to disable an alert. To disable a plan-level alert for
      # a specific subscription, you must include the `subscription_id`. The
      # `subscription_id` is not required for customer or subscription level alerts.
      sig do
        params(
          alert_configuration_id: String,
          subscription_id: T.nilable(String),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Alert)
      end
      def disable(
        alert_configuration_id,
        # Used to update the status of a plan alert scoped to this subscription_id
        subscription_id: nil,
        request_options: {}
      )
      end

      # This endpoint allows you to enable an alert. To enable a plan-level alert for a
      # specific subscription, you must include the `subscription_id`. The
      # `subscription_id` is not required for customer or subscription level alerts.
      sig do
        params(
          alert_configuration_id: String,
          subscription_id: T.nilable(String),
          request_options: Orb::RequestOptions::OrHash
        ).returns(Orb::Alert)
      end
      def enable(
        alert_configuration_id,
        # Used to update the status of a plan alert scoped to this subscription_id
        subscription_id: nil,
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
