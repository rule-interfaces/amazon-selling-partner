public import Coder
public import GraphQL_Interface
public import IETF_RFC_3339
import JSON_IETF_RFC_3339

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum SellerAnalyticsView {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsView> {
    public var startDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsView, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("startDate") }

    public var endDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsView, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("endDate") }

    public func totals<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsView, Value> {
        .init("totals", choosing: choose(.init())) { $0 }
    }

    public func metrics<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewGroupedBy> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewGroupedBy>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewGroupedBy, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsView, [Value?]> {
        .init("metrics", choosing: choose(.init())) { $0.optional.list }
    }

    public func sellerAttributes<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAttributes> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAttributes>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAttributes, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsView, Value?> {
        .init("sellerAttributes", choosing: choose(.init())) { $0.optional }
    }
}
