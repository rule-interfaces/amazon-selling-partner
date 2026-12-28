public import Amazon_Selling_Partner_Product_Type_Definitions_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ProductTypeDefinitions.Path {
    public struct ProductTypes: Sendable {
        package let contract: AmazonSellingPartnerProductTypeDefinitionsContracts.API
    }
}

extension Amazon.SellingPartner.ProductTypeDefinitions.Path {
    public var productTypes: Amazon.SellingPartner.ProductTypeDefinitions.Path.ProductTypes { .init(contract: contract) }
}

extension Amazon.SellingPartner.ProductTypeDefinitions.Path.ProductTypes {
    public func list(
        marketplaceIds: Amazon.SellingPartner.ProductTypeDefinitions.Joined<String>,
        keywords: Amazon.SellingPartner.ProductTypeDefinitions.Joined<String>? = nil,
        itemName: String? = nil,
        locale: String? = nil,
        searchLocale: String? = nil
    ) async throws(Amazon.SellingPartner.ProductTypeDefinitions.Failure) -> Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeList {
        try await self.contract.productTypes.list(
            AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                keywords: keywords,
                itemName: itemName,
                locale: locale,
                searchLocale: searchLocale
            )
        ).body
    }

    public func listReply(
        marketplaceIds: Amazon.SellingPartner.ProductTypeDefinitions.Joined<String>,
        keywords: Amazon.SellingPartner.ProductTypeDefinitions.Joined<String>? = nil,
        itemName: String? = nil,
        locale: String? = nil,
        searchLocale: String? = nil
    ) async throws(Amazon.SellingPartner.ProductTypeDefinitions.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply.ListHeaders, Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeList>
    {
        try await self.contract.productTypes.list(
            AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                keywords: keywords,
                itemName: itemName,
                locale: locale,
                searchLocale: searchLocale
            )
        )
    }
}
