public import Amazon_Selling_Partner_Product_Pricing_Types

extension Amazon.SellingPartner.ProductPricing.Path {
    public struct Offer: Sendable {
        package let contract: AmazonSellingPartnerProductPricingContracts.API
    }
}

extension Amazon.SellingPartner.ProductPricing.Path {
    public var offer: Amazon.SellingPartner.ProductPricing.Path.Offer { .init(contract: contract) }
}
