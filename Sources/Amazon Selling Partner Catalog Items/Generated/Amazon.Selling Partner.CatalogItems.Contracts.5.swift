public import Amazon_Selling_Partner_Catalog_Items_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.CatalogItems.Path {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerCatalogItemsContracts.API
        package let asin: String
    }
}

extension Amazon.`Selling Partner`.CatalogItems.Path {
    public func item(_ asin: String) -> Amazon.`Selling Partner`.CatalogItems.Path.Item { .init(contract: contract, asin: asin) }
}

extension Amazon.`Selling Partner`.CatalogItems.Path.Item {
    public func get(
        marketplaceIds: Amazon.`Selling Partner`.CatalogItems.Joined<String>,
        includedData: Amazon.`Selling Partner`.CatalogItems.Joined<AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery.IncludedData>? = nil,
        locale: String? = nil
    ) async throws(Amazon.`Selling Partner`.CatalogItems.Failure) -> Amazon.`Selling Partner`.CatalogItems.Item {
        try await self.contract.items.get(
            asin: self.asin,
            AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery(marketplaceIds: marketplaceIds, includedData: includedData, locale: locale)
        ).body
    }

    public func getReply(
        marketplaceIds: Amazon.`Selling Partner`.CatalogItems.Joined<String>,
        includedData: Amazon.`Selling Partner`.CatalogItems.Joined<AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery.IncludedData>? = nil,
        locale: String? = nil
    ) async throws(Amazon.`Selling Partner`.CatalogItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.GetHeaders, Amazon.`Selling Partner`.CatalogItems.Item>
    {
        try await self.contract.items.get(
            asin: self.asin,
            AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery(marketplaceIds: marketplaceIds, includedData: includedData, locale: locale)
        )
    }
}
