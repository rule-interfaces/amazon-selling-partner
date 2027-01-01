public import Amazon_Selling_Partner_Product_Pricing_V0_Types

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public struct Listings: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public var listings: Amazon.`Selling Partner`.ProductPricingV0.Path.Listings { .init(contract: contract) }
}
