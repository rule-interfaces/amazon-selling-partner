public import Amazon_Selling_Partner_Product_Pricing_V0_Types

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Batches.Products {
    public struct Pricing: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Batches.Products {
    public var pricing: Amazon.`Selling Partner`.ProductPricingV0.Path.Batches.Products.Pricing { .init(contract: contract) }
}
