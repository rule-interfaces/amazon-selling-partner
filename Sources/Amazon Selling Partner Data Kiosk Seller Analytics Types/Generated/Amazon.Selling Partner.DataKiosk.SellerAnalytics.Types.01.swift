public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum AccountHealth {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth> {
    public func accountHealthOrderCount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthOrderCount", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthNegativeFeedbackOrderCount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthNegativeFeedbackOrderCount", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthAtozClaimOrderCount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthAtozClaimOrderCount", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthChargebackClaimOrderCount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthChargebackClaimOrderCount", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthLateShipmentOrderCount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthLateShipmentOrderCount", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthPreFulfillmentCancelOrderCount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthPreFulfillmentCancelOrderCount", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthValidTrackingDefectPackageCount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthValidTrackingDefectPackageCount", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthPackageCount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthPackageCount", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthPackageUnits<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthPackageUnits", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthOnTimeDeliveryDefectPackageUnits<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthOnTimeDeliveryDefectPackageUnits", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthOnTimeDeliveryDefectPackageCount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthOnTimeDeliveryDefectPackageCount", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthOrderDefectRate<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthOrderDefectRate", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthNegativeFeedbackRate<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthNegativeFeedbackRate", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthAtozGuaranteeClaimRate<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthAtozGuaranteeClaimRate", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthChargebackClaimRate<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthChargebackClaimRate", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthLateShipmentRate<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthLateShipmentRate", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthPreFulfillmentCancelRate<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthPreFulfillmentCancelRate", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthValidTrackingRate<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthValidTrackingRate", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthOnTimeDeliveryRate<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthOnTimeDeliveryRate", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthRatingScore<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthRatingScore", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealthTotalOrderDefects<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("accountHealthTotalOrderDefects", choosing: choose(.init())) { $0.optional }
    }

    public func regionResolvedDefectsUnitT120Days<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("regionResolvedDefectsUnitT120Days", choosing: choose(.init())) { $0.optional }
    }

    public func regionIncorrectLabelDefectRateT120Days<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("regionIncorrectLabelDefectRateT120Days", choosing: choose(.init())) { $0.optional }
    }

    public func regionLabelMissingDefectRateT120Days<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("regionLabelMissingDefectRateT120Days", choosing: choose(.init())) { $0.optional }
    }

    public func regionInaccurateProductDefectRateT120Days<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("regionInaccurateProductDefectRateT120Days", choosing: choose(.init())) { $0.optional }
    }

    public func regionUnexpectedProductDefectRateT120Days<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("regionUnexpectedProductDefectRateT120Days", choosing: choose(.init())) { $0.optional }
    }

    public func regionOtherDefectsProductRelatedDefectRateT120Days<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("regionOtherDefectsProductRelatedDefectRateT120Days", choosing: choose(.init())) { $0.optional }
    }

    public func regionDistinctCountDefectTypeT120Days<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value?> {
        .init("regionDistinctCountDefectTypeT120Days", choosing: choose(.init())) { $0.optional }
    }
}
