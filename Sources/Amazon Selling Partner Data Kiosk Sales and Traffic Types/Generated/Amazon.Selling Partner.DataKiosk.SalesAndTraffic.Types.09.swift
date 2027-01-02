public import Coder
public import GraphQL_Interface
public import IETF_RFC_3339
import JSON_IETF_RFC_3339

extension Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic {
    public enum SalesAndTrafficByDate {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficByDate> {
    public var endDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficByDate, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("endDate") }

    public var marketplaceId: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficByDate, String> { .init("marketplaceId") }

    public func sales<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficByDate, Value> {
        .init("sales", choosing: choose(.init())) { $0 }
    }

    public var startDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficByDate, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("startDate") }

    public func traffic<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficByDate, Value> {
        .init("traffic", choosing: choose(.init())) { $0 }
    }
}
