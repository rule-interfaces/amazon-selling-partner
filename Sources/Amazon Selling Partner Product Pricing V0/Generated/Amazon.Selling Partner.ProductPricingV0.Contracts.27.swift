public import Amazon_Selling_Partner_Product_Pricing_V0_Types

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
        package let asin: String
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public func item(_ asin: String) -> Amazon.`Selling Partner`.ProductPricingV0.Path.Item { .init(contract: contract, asin: asin) }
}
