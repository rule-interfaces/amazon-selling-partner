public import Coder
public import GraphQL_Interface
public import IETF_RFC_3339
import JSON_IETF_RFC_3339

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum Promotion {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion> {
    public func promotionConversionRate<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, Value?> {
        .init("promotionConversionRate", choosing: choose(.init())) { $0.optional }
    }

    public func promotionGlanceViewCnt<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, Value?> {
        .init("promotionGlanceViewCnt", choosing: choose(.init())) { $0.optional }
    }

    public func promotionOrderedUnitsWithRevenue<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.UnitsWithValueAndBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.UnitsWithValueAndBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.UnitsWithValueAndBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, Value?> {
        .init("promotionOrderedUnitsWithRevenue", choosing: choose(.init())) { $0.optional }
    }

    public func promotionOrderedPrice<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AmountWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AmountWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AmountWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, Value?> {
        .init("promotionOrderedPrice", choosing: choose(.init())) { $0.optional }
    }

    public func promotionDiscountPct<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, Value?> {
        .init("promotionDiscountPct", choosing: choose(.init())) { $0.optional }
    }

    public func promotionDiscountAmt<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AmountWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AmountWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AmountWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, Value?> {
        .init("promotionDiscountAmt", choosing: choose(.init())) { $0.optional }
    }

    public var promotionStartDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?> { .init("promotionStartDate") }

    public var promotionEndDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?> { .init("promotionEndDate") }

    public var promotionAsinStateType: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, String?> { .init("promotionAsinStateType") }

    public var promotionType: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, String?> { .init("promotionType") }

    public var promotionStatus: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, String?> { .init("promotionStatus") }

    public func dealOurPrice<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AmountWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AmountWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AmountWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, Value?> {
        .init("dealOurPrice", choosing: choose(.init())) { $0.optional }
    }

    public var dealId: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, String?> { .init("dealId") }

    public var dealTitle: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, String?> { .init("dealTitle") }
}
