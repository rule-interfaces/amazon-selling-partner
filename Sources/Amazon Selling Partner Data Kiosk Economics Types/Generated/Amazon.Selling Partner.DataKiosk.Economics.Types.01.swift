public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum AdSummary {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.AdSummary> {
    public var adTypeName: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.AdSummary, String> { .init("adTypeName") }

    public func charge<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.AdSummary, Value?> {
        .init("charge", choosing: choose(.init())) { $0.optional }
    }
}
