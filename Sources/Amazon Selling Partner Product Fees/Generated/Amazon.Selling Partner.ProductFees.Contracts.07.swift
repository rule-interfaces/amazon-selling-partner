public import Amazon_Selling_Partner_Product_Fees_Types

extension Amazon.`Selling Partner`.ProductFees.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerProductFeesContracts.API
    }
}

extension Amazon.`Selling Partner`.ProductFees.Path {
    public var items: Amazon.`Selling Partner`.ProductFees.Path.Items { .init(contract: contract) }
}
