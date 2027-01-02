public import Coder
public import GraphQL_Interface
public import IETF_RFC_3339
import JSON_IETF_RFC_3339

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum Economics {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Economics> {
    public func ads<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.AdSummary> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.AdSummary>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.AdSummary, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, [Value?]?> {
        .init("ads", choosing: choose(.init())) { $0.optional.list.optional }
    }

    public var childAsin: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, String?> { .init("childAsin") }

    public func cost<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.PerUnitCost> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.PerUnitCost>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.PerUnitCost, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, Value?> {
        .init("cost", choosing: choose(.init())) { $0.optional }
    }

    public var endDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("endDate") }

    public func fees<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.FeeSummary> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.FeeSummary>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.FeeSummary, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, [Value?]> {
        .init("fees", choosing: choose(.init())) { $0.optional.list }
    }

    public var fnsku: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, String?> { .init("fnsku") }

    public var marketplaceId: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, String> { .init("marketplaceId") }

    public var msku: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, String?> { .init("msku") }

    public func netProceeds<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.NetProceeds> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.NetProceeds>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.NetProceeds, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, Value> {
        .init("netProceeds", choosing: choose(.init())) { $0 }
    }

    public var parentAsin: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, String> { .init("parentAsin") }

    public func sales<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Sales> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Sales>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Sales, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, Value> {
        .init("sales", choosing: choose(.init())) { $0 }
    }

    public var startDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("startDate") }
}
