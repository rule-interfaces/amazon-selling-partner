public import Amazon_Selling_Partner_Product_Pricing_V0_Types

extension Amazon.SellingPartner.ProductPricingV0.Path.Batches {
    public struct Products: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
    }
}

extension Amazon.SellingPartner.ProductPricingV0.Path.Batches {
    public var products: Amazon.SellingPartner.ProductPricingV0.Path.Batches.Products { .init(contract: contract) }
}
