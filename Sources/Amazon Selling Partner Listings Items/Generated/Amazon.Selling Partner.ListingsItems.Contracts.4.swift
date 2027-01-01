public import Amazon_Selling_Partner_Listings_Items_Types

extension Amazon.`Selling Partner`.ListingsItems.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerListingsItemsContracts.API
    }
}

extension Amazon.`Selling Partner`.ListingsItems.Path {
    public var items: Amazon.`Selling Partner`.ListingsItems.Path.Items { .init(contract: contract) }
}
