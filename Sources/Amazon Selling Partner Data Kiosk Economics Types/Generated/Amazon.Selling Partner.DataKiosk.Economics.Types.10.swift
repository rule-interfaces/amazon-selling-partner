public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum FeeSummary {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.FeeSummary> {
    @available(*, deprecated, message: "No longer recommended. Use the `charges` field to retrieve the charge summary.")
    public func charge<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Fee> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Fee>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Fee, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.FeeSummary, Value?> {
        .init("charge", choosing: choose(.init())) { $0.optional }
    }

    public func charges<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Fee> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Fee>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Fee, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.FeeSummary, [Value?]?> {
        .init("charges", choosing: choose(.init())) { $0.optional.list.optional }
    }

    public var feeTypeName: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.FeeSummary, String> { .init("feeTypeName") }
}
