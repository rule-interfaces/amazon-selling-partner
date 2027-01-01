public import Amazon_Selling_Partner_Product_Pricing_V0_Types

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public struct Batches: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public var batches: Amazon.`Selling Partner`.ProductPricingV0.Path.Batches { .init(contract: contract) }
}
