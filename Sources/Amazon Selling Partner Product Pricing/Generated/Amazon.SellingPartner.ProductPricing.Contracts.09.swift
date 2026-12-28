public import Amazon_Selling_Partner_Product_Pricing_Types

extension Amazon.SellingPartner.ProductPricing.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerProductPricingContracts.API
    }
}

extension Amazon.SellingPartner.ProductPricing.Path {
    public var items: Amazon.SellingPartner.ProductPricing.Path.Items { .init(contract: contract) }
}
