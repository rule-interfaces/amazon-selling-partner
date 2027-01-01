public import Amazon_Selling_Partner_Listings_Items_V2020_Types

extension Amazon.`Selling Partner`.ListingsItemsV2020.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerListingsItemsV2020Contracts.API
    }
}

extension Amazon.`Selling Partner`.ListingsItemsV2020.Path {
    public var items: Amazon.`Selling Partner`.ListingsItemsV2020.Path.Items { .init(contract: contract) }
}
