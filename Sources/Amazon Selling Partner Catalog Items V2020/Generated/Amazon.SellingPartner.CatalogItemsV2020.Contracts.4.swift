public import Amazon_Selling_Partner_Catalog_Items_V2020_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.CatalogItemsV2020.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerCatalogItemsV2020Contracts.API
    }
}

extension Amazon.SellingPartner.CatalogItemsV2020.Path {
    public var items: Amazon.SellingPartner.CatalogItemsV2020.Path.Items { .init(contract: contract) }
}

extension Amazon.SellingPartner.CatalogItemsV2020.Path.Items {
    public func list(
        keywords: Amazon.SellingPartner.CatalogItemsV2020.Joined<String>,
        marketplaceIds: Amazon.SellingPartner.CatalogItemsV2020.Joined<String>,
        includedData: Amazon.SellingPartner.CatalogItemsV2020.Joined<AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.ListQuery.IncludedData>? = nil,
        brandNames: Amazon.SellingPartner.CatalogItemsV2020.Joined<String>? = nil,
        classificationIds: Amazon.SellingPartner.CatalogItemsV2020.Joined<String>? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        keywordsLocale: String? = nil,
        locale: String? = nil
    ) async throws(Amazon.SellingPartner.CatalogItemsV2020.Failure) -> Amazon.SellingPartner.CatalogItemsV2020.ItemSearchResults {
        try await self.contract.items.list(
            AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.ListQuery(
                keywords: keywords,
                marketplaceIds: marketplaceIds,
                includedData: includedData,
                brandNames: brandNames,
                classificationIds: classificationIds,
                pageSize: pageSize,
                pageToken: pageToken,
                keywordsLocale: keywordsLocale,
                locale: locale
            )
        ).body
    }

    public func listReply(
        keywords: Amazon.SellingPartner.CatalogItemsV2020.Joined<String>,
        marketplaceIds: Amazon.SellingPartner.CatalogItemsV2020.Joined<String>,
        includedData: Amazon.SellingPartner.CatalogItemsV2020.Joined<AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.ListQuery.IncludedData>? = nil,
        brandNames: Amazon.SellingPartner.CatalogItemsV2020.Joined<String>? = nil,
        classificationIds: Amazon.SellingPartner.CatalogItemsV2020.Joined<String>? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        keywordsLocale: String? = nil,
        locale: String? = nil
    ) async throws(Amazon.SellingPartner.CatalogItemsV2020.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply.ListHeaders, Amazon.SellingPartner.CatalogItemsV2020.ItemSearchResults>
    {
        try await self.contract.items.list(
            AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.ListQuery(
                keywords: keywords,
                marketplaceIds: marketplaceIds,
                includedData: includedData,
                brandNames: brandNames,
                classificationIds: classificationIds,
                pageSize: pageSize,
                pageToken: pageToken,
                keywordsLocale: keywordsLocale,
                locale: locale
            )
        )
    }
}
