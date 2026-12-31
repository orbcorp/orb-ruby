# typed: strong

module Orb
  module Models
    class Coupon < Orb::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Orb::Coupon, Orb::Internal::AnyHash) }

      # Also referred to as coupon_id in this documentation.
      sig { returns(String) }
      attr_accessor :id

      # An archived coupon can no longer be redeemed. Active coupons will have a value
      # of null for `archived_at`; this field will be non-null for archived coupons.
      sig { returns(T.nilable(Time)) }
      attr_accessor :archived_at

      # The currency or custom pricing unit of an amount discount coupon. The coupon can
      # only be redeemed on subscriptions invoiced in it. `null` for percentage discount
      # coupons.
      sig { returns(T.nilable(String)) }
      attr_accessor :currency

      sig { returns(Orb::Coupon::Discount::Variants) }
      attr_accessor :discount

      # This allows for a coupon's discount to apply for a limited time (determined in
      # months); a `null` value here means "unlimited time".
      sig { returns(T.nilable(Integer)) }
      attr_accessor :duration_in_months

      # The maximum number of redemptions allowed for this coupon before it is
      # exhausted; `null` here means "unlimited".
      sig { returns(T.nilable(Integer)) }
      attr_accessor :max_redemptions

      # This string can be used to redeem this coupon for a given subscription.
      sig { returns(String) }
      attr_accessor :redemption_code

      # The number of times this coupon has been redeemed.
      sig { returns(Integer) }
      attr_accessor :times_redeemed

      # A coupon represents a reusable discount configuration that can be applied either
      # as a fixed or percentage amount to an invoice or subscription. Coupons are
      # activated using a redemption code, which applies the discount to a subscription
      # or invoice. The duration of a coupon determines how long it remains available
      # for use by end users.
      sig do
        params(
          id: String,
          archived_at: T.nilable(Time),
          currency: T.nilable(String),
          discount:
            T.any(Orb::PercentageDiscount::OrHash, Orb::AmountDiscount::OrHash),
          duration_in_months: T.nilable(Integer),
          max_redemptions: T.nilable(Integer),
          redemption_code: String,
          times_redeemed: Integer
        ).returns(T.attached_class)
      end
      def self.new(
        # Also referred to as coupon_id in this documentation.
        id:,
        # An archived coupon can no longer be redeemed. Active coupons will have a value
        # of null for `archived_at`; this field will be non-null for archived coupons.
        archived_at:,
        # The currency or custom pricing unit of an amount discount coupon. The coupon can
        # only be redeemed on subscriptions invoiced in it. `null` for percentage discount
        # coupons.
        currency:,
        discount:,
        # This allows for a coupon's discount to apply for a limited time (determined in
        # months); a `null` value here means "unlimited time".
        duration_in_months:,
        # The maximum number of redemptions allowed for this coupon before it is
        # exhausted; `null` here means "unlimited".
        max_redemptions:,
        # This string can be used to redeem this coupon for a given subscription.
        redemption_code:,
        # The number of times this coupon has been redeemed.
        times_redeemed:
      )
      end

      sig do
        override.returns(
          {
            id: String,
            archived_at: T.nilable(Time),
            currency: T.nilable(String),
            discount: Orb::Coupon::Discount::Variants,
            duration_in_months: T.nilable(Integer),
            max_redemptions: T.nilable(Integer),
            redemption_code: String,
            times_redeemed: Integer
          }
        )
      end
      def to_hash
      end

      module Discount
        extend Orb::Internal::Type::Union

        Variants =
          T.type_alias { T.any(Orb::PercentageDiscount, Orb::AmountDiscount) }

        sig { override.returns(T::Array[Orb::Coupon::Discount::Variants]) }
        def self.variants
        end
      end
    end
  end
end
