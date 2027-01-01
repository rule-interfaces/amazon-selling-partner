public import Amazon_Selling_Partner_Product_Pricing_Types

extension Amazon.`Selling Partner`.ProductPricing.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerProductPricingContracts.API
    }
}

extension Amazon.`Selling Partner`.ProductPricing.Path {
    public var items: Amazon.`Selling Partner`.ProductPricing.Path.Items { .init(contract: contract) }
}
