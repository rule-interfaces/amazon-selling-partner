public import Amazon_Selling_Partner_Product_Pricing_V0_Types

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public struct Listing: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
        package let sellerSku: String
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public func listing(_ sellerSku: String) -> Amazon.`Selling Partner`.ProductPricingV0.Path.Listing { .init(contract: contract, sellerSku: sellerSku) }
}
