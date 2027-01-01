public import Amazon_Selling_Partner_Product_Pricing_V0_Types

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Batches.Products.Pricing {
    public struct V0: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Batches.Products.Pricing {
    public var v0: Amazon.`Selling Partner`.ProductPricingV0.Path.Batches.Products.Pricing.V0 { .init(contract: contract) }
}
