public import Coder
public import GraphQL_Interface
public import IETF_RFC_3339
import JSON_IETF_RFC_3339

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum ManufacturingView {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingView> {
    public var endDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingView, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("endDate") }

    public var marketplaceId: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingView, String> { .init("marketplaceId") }

    public func metrics<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetricsGroupedBy> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetricsGroupedBy>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetricsGroupedBy, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingView, [Value?]> {
        .init("metrics", choosing: choose(.init())) { $0.optional.list }
    }

    public var startDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingView, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("startDate") }

    public func totals<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingView, Value> {
        .init("totals", choosing: choose(.init())) { $0 }
    }
}
