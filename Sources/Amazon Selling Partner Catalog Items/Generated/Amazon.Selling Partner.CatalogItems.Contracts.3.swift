public import Amazon_Selling_Partner_Catalog_Items_Types

extension Amazon.`Selling Partner`.CatalogItems {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerCatalogItemsContracts.API

        public init(_ api: AmazonSellingPartnerCatalogItemsContracts.API) { contract = api }
    }
}
