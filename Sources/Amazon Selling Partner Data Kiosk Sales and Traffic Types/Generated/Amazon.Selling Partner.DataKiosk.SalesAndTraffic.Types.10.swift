public import Coder
public import GraphQL_Interface
public import IETF_RFC_3339
import JSON_IETF_RFC_3339

extension Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic {
    public enum SalesAndTrafficTrends {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficTrends> {
    public var asinAggregation: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficTrends, Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.AsinGranularity> {
        .init("asinAggregation")
    }

    public var childAsin: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficTrends, String?> { .init("childAsin") }

    public var endDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficTrends, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("endDate") }

    public var marketplaceId: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficTrends, String> { .init("marketplaceId") }

    public var parentAsin: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficTrends, String> { .init("parentAsin") }

    public func sales<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficTrends, Value> {
        .init("sales", choosing: choose(.init())) { $0 }
    }

    public var sku: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficTrends, String?> { .init("sku") }

    public var startDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficTrends, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("startDate") }

    public func traffic<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficTrends, Value> {
        .init("traffic", choosing: choose(.init())) { $0 }
    }
}
