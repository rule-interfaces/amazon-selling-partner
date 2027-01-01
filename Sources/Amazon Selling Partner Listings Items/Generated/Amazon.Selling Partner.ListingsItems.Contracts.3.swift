public import Amazon_Selling_Partner_Listings_Items_Types

extension Amazon.`Selling Partner`.ListingsItems {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerListingsItemsContracts.API

        public init(_ api: AmazonSellingPartnerListingsItemsContracts.API) { contract = api }
    }
}
