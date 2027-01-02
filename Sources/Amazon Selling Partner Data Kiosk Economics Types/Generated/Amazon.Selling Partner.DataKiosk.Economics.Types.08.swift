public import Coder
public import GraphQL_Interface
public import IETF_RFC_3339
import JSON_IETF_RFC_3339

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum Fee {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Fee> {
    public func aggregatedDetail<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Fee, Value> {
        .init("aggregatedDetail", choosing: choose(.init())) { $0 }
    }

    public func components<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.FeeComponent> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.FeeComponent>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.FeeComponent, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Fee, [Value?]?> {
        .init("components", choosing: choose(.init())) { $0.optional.list.optional }
    }

    public var endDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Fee, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?> { .init("endDate") }

    public var identifier: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Fee, String> { .init("identifier") }

    public func properties<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsProperty> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsProperty>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsProperty, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Fee, [Value?]?> {
        .init("properties", choosing: choose(.init())) { $0.optional.list.optional }
    }

    public var startDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Fee, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?> { .init("startDate") }
}
