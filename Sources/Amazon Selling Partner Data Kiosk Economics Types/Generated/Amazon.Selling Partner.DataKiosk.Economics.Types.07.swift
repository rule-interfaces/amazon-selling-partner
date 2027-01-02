public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum FbaPerUnitCost {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.FbaPerUnitCost> {
    public func shippingToAmazonCost<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.FbaPerUnitCost, Value?> {
        .init("shippingToAmazonCost", choosing: choose(.init())) { $0.optional }
    }
}
