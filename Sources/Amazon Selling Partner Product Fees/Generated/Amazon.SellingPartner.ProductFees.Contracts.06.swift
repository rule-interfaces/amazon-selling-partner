public import Amazon_Selling_Partner_Product_Fees_Types

extension Amazon.SellingPartner.ProductFees.Path {
    public struct Listings: Sendable {
        package let contract: AmazonSellingPartnerProductFeesContracts.API
    }
}

extension Amazon.SellingPartner.ProductFees.Path {
    public var listings: Amazon.SellingPartner.ProductFees.Path.Listings { .init(contract: contract) }
}
