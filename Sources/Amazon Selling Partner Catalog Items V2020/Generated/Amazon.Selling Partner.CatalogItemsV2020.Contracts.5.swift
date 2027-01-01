public import Amazon_Selling_Partner_Catalog_Items_V2020_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.CatalogItemsV2020.Path {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerCatalogItemsV2020Contracts.API
        package let asin: String
    }
}

extension Amazon.`Selling Partner`.CatalogItemsV2020.Path {
    public func item(_ asin: String) -> Amazon.`Selling Partner`.CatalogItemsV2020.Path.Item { .init(contract: contract, asin: asin) }
}

extension Amazon.`Selling Partner`.CatalogItemsV2020.Path.Item {
    public func get(
        marketplaceIds: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<String>,
        includedData: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.GetQuery.IncludedData>? = nil,
        locale: String? = nil
    ) async throws(Amazon.`Selling Partner`.CatalogItemsV2020.Failure) -> Amazon.`Selling Partner`.CatalogItemsV2020.Item {
        try await self.contract.items.get(
            asin: self.asin,
            AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.GetQuery(marketplaceIds: marketplaceIds, includedData: includedData, locale: locale)
        ).body
    }

    public func getReply(
        marketplaceIds: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<String>,
        includedData: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.GetQuery.IncludedData>? = nil,
        locale: String? = nil
    ) async throws(Amazon.`Selling Partner`.CatalogItemsV2020.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply.GetHeaders, Amazon.`Selling Partner`.CatalogItemsV2020.Item>
    {
        try await self.contract.items.get(
            asin: self.asin,
            AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.GetQuery(marketplaceIds: marketplaceIds, includedData: includedData, locale: locale)
        )
    }
}
