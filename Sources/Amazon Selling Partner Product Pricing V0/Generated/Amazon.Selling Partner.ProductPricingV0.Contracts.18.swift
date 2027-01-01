public import Amazon_Selling_Partner_Product_Pricing_V0_Types

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public var items: Amazon.`Selling Partner`.ProductPricingV0.Path.Items { .init(contract: contract) }
}
