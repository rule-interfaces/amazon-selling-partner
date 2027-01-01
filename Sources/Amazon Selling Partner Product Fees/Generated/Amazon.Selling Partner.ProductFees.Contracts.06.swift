public import Amazon_Selling_Partner_Product_Fees_Types

extension Amazon.`Selling Partner`.ProductFees.Path {
    public struct Listings: Sendable {
        package let contract: AmazonSellingPartnerProductFeesContracts.API
    }
}

extension Amazon.`Selling Partner`.ProductFees.Path {
    public var listings: Amazon.`Selling Partner`.ProductFees.Path.Listings { .init(contract: contract) }
}
