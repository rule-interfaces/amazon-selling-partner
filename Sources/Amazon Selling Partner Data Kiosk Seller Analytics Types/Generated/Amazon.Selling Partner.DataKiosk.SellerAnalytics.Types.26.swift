public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum SellerAttributes {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAttributes> {
    public var sellerStoreUrl: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAttributes, String?> { .init("sellerStoreURL") }

    public var isFbaRegistered: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAttributes, String?> { .init("isFBARegistered") }

    public var isBrandOwner: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAttributes, String?> { .init("isBrandOwner") }

    public var sellerFraudStatus: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAttributes, String?> { .init("sellerFraudStatus") }

    public func sellerTenure<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAttributes, Value?> {
        .init("sellerTenure", choosing: choose(.init())) { $0.optional }
    }
}
