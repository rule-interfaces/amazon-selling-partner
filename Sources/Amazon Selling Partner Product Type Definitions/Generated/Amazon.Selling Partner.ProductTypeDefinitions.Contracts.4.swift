public import Amazon_Selling_Partner_Product_Type_Definitions_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ProductTypeDefinitions.Path {
    public struct ProductTypes: Sendable {
        package let contract: AmazonSellingPartnerProductTypeDefinitionsContracts.API
    }
}

extension Amazon.`Selling Partner`.ProductTypeDefinitions.Path {
    public var productTypes: Amazon.`Selling Partner`.ProductTypeDefinitions.Path.ProductTypes { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.ProductTypeDefinitions.Path.ProductTypes {
    public func list(
        marketplaceIds: Amazon.`Selling Partner`.ProductTypeDefinitions.Joined<String>,
        keywords: Amazon.`Selling Partner`.ProductTypeDefinitions.Joined<String>? = nil,
        itemName: String? = nil,
        locale: String? = nil,
        searchLocale: String? = nil
    ) async throws(Amazon.`Selling Partner`.ProductTypeDefinitions.Failure) -> Amazon.`Selling Partner`.ProductTypeDefinitions.ProductTypeList {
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
        marketplaceIds: Amazon.`Selling Partner`.ProductTypeDefinitions.Joined<String>,
        keywords: Amazon.`Selling Partner`.ProductTypeDefinitions.Joined<String>? = nil,
        itemName: String? = nil,
        locale: String? = nil,
        searchLocale: String? = nil
    ) async throws(Amazon.`Selling Partner`.ProductTypeDefinitions.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply.ListHeaders, Amazon.`Selling Partner`.ProductTypeDefinitions.ProductTypeList>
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
