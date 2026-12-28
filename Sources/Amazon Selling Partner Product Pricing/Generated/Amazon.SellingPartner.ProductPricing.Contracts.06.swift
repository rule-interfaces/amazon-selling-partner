public import Amazon_Selling_Partner_Product_Pricing_Types

extension Amazon.SellingPartner.ProductPricing {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerProductPricingContracts.API

        public init(_ api: AmazonSellingPartnerProductPricingContracts.API) { contract = api }
    }
}
