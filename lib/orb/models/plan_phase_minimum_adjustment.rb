# frozen_string_literal: true

module Orb
  module Models
    class PlanPhaseMinimumAdjustment < Orb::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute adjustment_type
      #
      #   @return [Symbol, Orb::Models::PlanPhaseMinimumAdjustment::AdjustmentType]
      required :adjustment_type, enum: -> { Orb::PlanPhaseMinimumAdjustment::AdjustmentType }

      # @!attribute applies_to_price_ids
      #   @deprecated
      #
      #   The price IDs that this adjustment applies to.
      #
      #   @return [Array<String>]
      required :applies_to_price_ids, Orb::Internal::Type::ArrayOf[String]

      # @!attribute filters
      #   The filters that determine which prices to apply this adjustment to.
      #
      #   @return [Array<Orb::Models::PlanPhaseMinimumAdjustment::Filter>]
      required :filters, -> { Orb::Internal::Type::ArrayOf[Orb::PlanPhaseMinimumAdjustment::Filter] }

      # @!attribute is_invoice_level
      #   True for adjustments that apply to an entire invoice, false for adjustments that
      #   apply to only one price.
      #
      #   @return [Boolean]
      required :is_invoice_level, Orb::Internal::Type::Boolean

      # @!attribute item_id
      #   The item ID that revenue from this minimum will be attributed to.
      #
      #   @return [String]
      required :item_id, String

      # @!attribute minimum_amount
      #   The minimum amount to charge in a given billing period for the prices this
      #   adjustment applies to.
      #
      #   @return [String]
      required :minimum_amount, String

      # @!attribute plan_phase_order
      #   The plan phase in which this adjustment is active.
      #
      #   @return [Integer, nil]
      required :plan_phase_order, Integer, nil?: true

      # @!attribute reason
      #   The reason for the adjustment.
      #
      #   @return [String, nil]
      required :reason, String, nil?: true

      # @!attribute replaces_adjustment_id
      #   The adjustment id this adjustment replaces. This adjustment will take the place
      #   of the replaced adjustment in plan version migrations.
      #
      #   @return [String, nil]
      required :replaces_adjustment_id, String, nil?: true

      # @!attribute prorated
      #   If true, the minimum amount is prorated for partial billing periods. If false,
      #   the full minimum amount is enforced in every billing period it applies to.
      #
      #   @return [Boolean, nil]
      optional :prorated, Orb::Internal::Type::Boolean

      # @!method initialize(id:, adjustment_type:, applies_to_price_ids:, filters:, is_invoice_level:, item_id:, minimum_amount:, plan_phase_order:, reason:, replaces_adjustment_id:, prorated: nil)
      #   Some parameter documentations has been truncated, see
      #   {Orb::Models::PlanPhaseMinimumAdjustment} for more details.
      #
      #   @param id [String]
      #
      #   @param adjustment_type [Symbol, Orb::Models::PlanPhaseMinimumAdjustment::AdjustmentType]
      #
      #   @param applies_to_price_ids [Array<String>] The price IDs that this adjustment applies to.
      #
      #   @param filters [Array<Orb::Models::PlanPhaseMinimumAdjustment::Filter>] The filters that determine which prices to apply this adjustment to.
      #
      #   @param is_invoice_level [Boolean] True for adjustments that apply to an entire invoice, false for adjustments that
      #
      #   @param item_id [String] The item ID that revenue from this minimum will be attributed to.
      #
      #   @param minimum_amount [String] The minimum amount to charge in a given billing period for the prices this adjus
      #
      #   @param plan_phase_order [Integer, nil] The plan phase in which this adjustment is active.
      #
      #   @param reason [String, nil] The reason for the adjustment.
      #
      #   @param replaces_adjustment_id [String, nil] The adjustment id this adjustment replaces. This adjustment will take the place
      #
      #   @param prorated [Boolean] If true, the minimum amount is prorated for partial billing periods. If false, t

      # @see Orb::Models::PlanPhaseMinimumAdjustment#adjustment_type
      module AdjustmentType
        extend Orb::Internal::Type::Enum

        MINIMUM = :minimum

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      class Filter < Orb::Internal::Type::BaseModel
        # @!attribute field
        #   The property of the price to filter on.
        #
        #   @return [Symbol, Orb::Models::PlanPhaseMinimumAdjustment::Filter::Field]
        required :field, enum: -> { Orb::PlanPhaseMinimumAdjustment::Filter::Field }

        # @!attribute operator
        #   Should prices that match the filter be included or excluded.
        #
        #   @return [Symbol, Orb::Models::PlanPhaseMinimumAdjustment::Filter::Operator]
        required :operator, enum: -> { Orb::PlanPhaseMinimumAdjustment::Filter::Operator }

        # @!attribute values
        #   The IDs or values that match this filter.
        #
        #   @return [Array<String>]
        required :values, Orb::Internal::Type::ArrayOf[String]

        # @!method initialize(field:, operator:, values:)
        #   @param field [Symbol, Orb::Models::PlanPhaseMinimumAdjustment::Filter::Field] The property of the price to filter on.
        #
        #   @param operator [Symbol, Orb::Models::PlanPhaseMinimumAdjustment::Filter::Operator] Should prices that match the filter be included or excluded.
        #
        #   @param values [Array<String>] The IDs or values that match this filter.

        # The property of the price to filter on.
        #
        # @see Orb::Models::PlanPhaseMinimumAdjustment::Filter#field
        module Field
          extend Orb::Internal::Type::Enum

          PRICE_ID = :price_id
          ITEM_ID = :item_id
          PRICE_TYPE = :price_type
          CURRENCY = :currency
          PRICING_UNIT_ID = :pricing_unit_id

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Should prices that match the filter be included or excluded.
        #
        # @see Orb::Models::PlanPhaseMinimumAdjustment::Filter#operator
        module Operator
          extend Orb::Internal::Type::Enum

          INCLUDES = :includes
          EXCLUDES = :excludes

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
