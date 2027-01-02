public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum Query {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Query> {
    public func analytics<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Analytics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Analytics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Analytics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Query, Value?> {
        .init("analytics_economics_2024_03_15", choosing: choose(.init())) { $0.optional }
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Economics.Query {
    public static var root: GraphQL.Root<Amazon.`Selling Partner`.DataKiosk.Economics.Query> {
        .init(
            .query,
            enumerations: [
                "ActionType",
                "DateGranularity",
                "EconomicsPreviewDateGranularity",
                "EconomicsPreviewProductIdentifierGranularity",
                "FeeType",
                "PreviewFeeType",
                "ProductIdentifierGranularity",
                "ProductIdentifierType",
            ],
            members: [
                "EconomicsAggregation": ["date": "DateGranularity", "productId": "ProductIdentifierGranularity"],
                "EconomicsPreviewAggregation": ["date": "EconomicsPreviewDateGranularity", "productId": "EconomicsPreviewProductIdentifierGranularity"],
                "Product": ["identifier": "ProductIdentifier", "inputContext": "ProductInputContext"],
                "ProductIdentifier": ["type": "ProductIdentifierType"],
                "ProductInputContext": ["itemPrice": "AmountInput", "shippingCost": "AmountInput"],
            ]
        )
    }
}
