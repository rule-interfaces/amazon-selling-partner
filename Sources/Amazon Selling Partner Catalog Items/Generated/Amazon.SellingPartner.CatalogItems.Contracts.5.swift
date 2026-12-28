public import Amazon_Selling_Partner_Catalog_Items_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.CatalogItems.Path {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerCatalogItemsContracts.API
        package let asin: String
    }
}

extension Amazon.SellingPartner.CatalogItems.Path {
    public func item(_ asin: String) -> Amazon.SellingPartner.CatalogItems.Path.Item { .init(contract: contract, asin: asin) }
}

extension Amazon.SellingPartner.CatalogItems.Path.Item {
    public func get(
        marketplaceIds: Amazon.SellingPartner.CatalogItems.Joined<String>,
        includedData: Amazon.SellingPartner.CatalogItems.Joined<AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery.IncludedData>? = nil,
        locale: String? = nil
    ) async throws(Amazon.SellingPartner.CatalogItems.Failure) -> Amazon.SellingPartner.CatalogItems.Item {
        try await self.contract.items.get(
            asin: self.asin,
            AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery(marketplaceIds: marketplaceIds, includedData: includedData, locale: locale)
        ).body
    }

    public func getReply(
        marketplaceIds: Amazon.SellingPartner.CatalogItems.Joined<String>,
        includedData: Amazon.SellingPartner.CatalogItems.Joined<AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery.IncludedData>? = nil,
        locale: String? = nil
    ) async throws(Amazon.SellingPartner.CatalogItems.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.GetHeaders, Amazon.SellingPartner.CatalogItems.Item> {
        try await self.contract.items.get(
            asin: self.asin,
            AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery(marketplaceIds: marketplaceIds, includedData: includedData, locale: locale)
        )
    }
}
