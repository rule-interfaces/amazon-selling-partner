public import Amazon_Selling_Partner_Catalog_Items_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.CatalogItems.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerCatalogItemsContracts.API
    }
}

extension Amazon.`Selling Partner`.CatalogItems.Path {
    public var items: Amazon.`Selling Partner`.CatalogItems.Path.Items { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.CatalogItems.Path.Items {
    public func list(
        marketplaceIds: Amazon.`Selling Partner`.CatalogItems.Joined<String>,
        identifiers: Amazon.`Selling Partner`.CatalogItems.Joined<String>? = nil,
        identifiersType: AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IdentifiersType? = nil,
        includedData: Amazon.`Selling Partner`.CatalogItems.Joined<AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IncludedData>? = nil,
        locale: String? = nil,
        sellerId: String? = nil,
        keywords: Amazon.`Selling Partner`.CatalogItems.Joined<String>? = nil,
        brandNames: Amazon.`Selling Partner`.CatalogItems.Joined<String>? = nil,
        classificationIds: Amazon.`Selling Partner`.CatalogItems.Joined<String>? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        keywordsLocale: String? = nil
    ) async throws(Amazon.`Selling Partner`.CatalogItems.Failure) -> Amazon.`Selling Partner`.CatalogItems.ItemSearchResults {
        try await self.contract.items.list(
            AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                identifiers: identifiers,
                identifiersType: identifiersType,
                includedData: includedData,
                locale: locale,
                sellerId: sellerId,
                keywords: keywords,
                brandNames: brandNames,
                classificationIds: classificationIds,
                pageSize: pageSize,
                pageToken: pageToken,
                keywordsLocale: keywordsLocale
            )
        ).body
    }

    public func listReply(
        marketplaceIds: Amazon.`Selling Partner`.CatalogItems.Joined<String>,
        identifiers: Amazon.`Selling Partner`.CatalogItems.Joined<String>? = nil,
        identifiersType: AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IdentifiersType? = nil,
        includedData: Amazon.`Selling Partner`.CatalogItems.Joined<AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IncludedData>? = nil,
        locale: String? = nil,
        sellerId: String? = nil,
        keywords: Amazon.`Selling Partner`.CatalogItems.Joined<String>? = nil,
        brandNames: Amazon.`Selling Partner`.CatalogItems.Joined<String>? = nil,
        classificationIds: Amazon.`Selling Partner`.CatalogItems.Joined<String>? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        keywordsLocale: String? = nil
    ) async throws(Amazon.`Selling Partner`.CatalogItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.ListHeaders, Amazon.`Selling Partner`.CatalogItems.ItemSearchResults>
    {
        try await self.contract.items.list(
            AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                identifiers: identifiers,
                identifiersType: identifiersType,
                includedData: includedData,
                locale: locale,
                sellerId: sellerId,
                keywords: keywords,
                brandNames: brandNames,
                classificationIds: classificationIds,
                pageSize: pageSize,
                pageToken: pageToken,
                keywordsLocale: keywordsLocale
            )
        )
    }
}
