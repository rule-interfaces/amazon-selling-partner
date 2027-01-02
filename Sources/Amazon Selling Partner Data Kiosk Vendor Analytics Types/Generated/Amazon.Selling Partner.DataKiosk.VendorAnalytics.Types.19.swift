public import Coder
public import GraphQL_Interface
public import IETF_RFC_3339
import JSON_IETF_RFC_3339

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum SourcingView {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingView> {
    public var endDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingView, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("endDate") }

    public var marketplaceId: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingView, String> { .init("marketplaceId") }

    public func metrics<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingViewMetricsGroupedBy> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingViewMetricsGroupedBy>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingViewMetricsGroupedBy, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingView, [Value?]> {
        .init("metrics", choosing: choose(.init())) { $0.optional.list }
    }

    public var startDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingView, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("startDate") }

    public func totals<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingViewMetrics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingViewMetrics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingViewMetrics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingView, Value> {
        .init("totals", choosing: choose(.init())) { $0 }
    }
}
