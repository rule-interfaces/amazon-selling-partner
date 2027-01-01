public import Amazon_Selling_Partner_Product_Pricing_Types

extension Amazon.`Selling Partner`.ProductPricing.Path {
    public struct Offer: Sendable {
        package let contract: AmazonSellingPartnerProductPricingContracts.API
    }
}

extension Amazon.`Selling Partner`.ProductPricing.Path {
    public var offer: Amazon.`Selling Partner`.ProductPricing.Path.Offer { .init(contract: contract) }
}
