public import Amazon_Selling_Partner_Catalog_Items_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.CatalogItems.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerCatalogItemsContracts.API
    }
}

extension Amazon.SellingPartner.CatalogItems.Path {
    public var items: Amazon.SellingPartner.CatalogItems.Path.Items { .init(contract: contract) }
}

extension Amazon.SellingPartner.CatalogItems.Path.Items {
    public func list(
        marketplaceIds: Amazon.SellingPartner.CatalogItems.Joined<String>,
        identifiers: Amazon.SellingPartner.CatalogItems.Joined<String>? = nil,
        identifiersType: AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IdentifiersType? = nil,
        includedData: Amazon.SellingPartner.CatalogItems.Joined<AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IncludedData>? = nil,
        locale: String? = nil,
        sellerId: String? = nil,
        keywords: Amazon.SellingPartner.CatalogItems.Joined<String>? = nil,
        brandNames: Amazon.SellingPartner.CatalogItems.Joined<String>? = nil,
        classificationIds: Amazon.SellingPartner.CatalogItems.Joined<String>? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        keywordsLocale: String? = nil
    ) async throws(Amazon.SellingPartner.CatalogItems.Failure) -> Amazon.SellingPartner.CatalogItems.ItemSearchResults {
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
        marketplaceIds: Amazon.SellingPartner.CatalogItems.Joined<String>,
        identifiers: Amazon.SellingPartner.CatalogItems.Joined<String>? = nil,
        identifiersType: AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IdentifiersType? = nil,
        includedData: Amazon.SellingPartner.CatalogItems.Joined<AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IncludedData>? = nil,
        locale: String? = nil,
        sellerId: String? = nil,
        keywords: Amazon.SellingPartner.CatalogItems.Joined<String>? = nil,
        brandNames: Amazon.SellingPartner.CatalogItems.Joined<String>? = nil,
        classificationIds: Amazon.SellingPartner.CatalogItems.Joined<String>? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        keywordsLocale: String? = nil
    ) async throws(Amazon.SellingPartner.CatalogItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.ListHeaders, Amazon.SellingPartner.CatalogItems.ItemSearchResults>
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
