public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum GroupByAttributes {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes> {
    public var asin: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes, String?> { .init("asin") }

    public var productTitle: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes, String?> { .init("productTitle") }

    public var msku: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes, String?> { .init("msku") }

    public var brand: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes, String?> { .init("brand") }

    public var brandCode: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes, String?> { .init("brandCode") }

    public var parentAsin: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes, String?> { .init("parentAsin") }

    public var fulfilmentChannel: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes, String?> { .init("fulfilmentChannel") }

    public var productGroup: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes, String?> { .init("productGroup") }

    public var marketplaceId: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes, String?> { .init("marketplaceId") }

    public var encryptedMerchantCustomerId: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes, String?> { .init("encryptedMerchantCustomerId") }
}
