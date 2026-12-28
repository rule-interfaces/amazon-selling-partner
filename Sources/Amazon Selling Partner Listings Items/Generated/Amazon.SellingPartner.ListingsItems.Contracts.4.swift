public import Amazon_Selling_Partner_Listings_Items_Types

extension Amazon.SellingPartner.ListingsItems.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerListingsItemsContracts.API
    }
}

extension Amazon.SellingPartner.ListingsItems.Path {
    public var items: Amazon.SellingPartner.ListingsItems.Path.Items { .init(contract: contract) }
}
