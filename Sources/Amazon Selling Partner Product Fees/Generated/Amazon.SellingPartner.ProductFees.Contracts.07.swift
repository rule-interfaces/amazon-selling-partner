public import Amazon_Selling_Partner_Product_Fees_Types

extension Amazon.SellingPartner.ProductFees.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerProductFeesContracts.API
    }
}

extension Amazon.SellingPartner.ProductFees.Path {
    public var items: Amazon.SellingPartner.ProductFees.Path.Items { .init(contract: contract) }
}
