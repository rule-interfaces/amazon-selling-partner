public import Amazon_Selling_Partner_Product_Type_Definitions_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ProductTypeDefinitions.Path {
    public struct ProductType: Sendable {
        package let contract: AmazonSellingPartnerProductTypeDefinitionsContracts.API
        package let productType: String
    }
}

extension Amazon.SellingPartner.ProductTypeDefinitions.Path {
    public func productType(_ productType: String) -> Amazon.SellingPartner.ProductTypeDefinitions.Path.ProductType { .init(contract: contract, productType: productType) }
}

extension Amazon.SellingPartner.ProductTypeDefinitions.Path.ProductType {
    public func get(
        marketplaceIds: Amazon.SellingPartner.ProductTypeDefinitions.Joined<String>,
        sellerId: String? = nil,
        productTypeVersion: String? = nil,
        requirements: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.Requirements? = nil,
        requirementsEnforced: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.RequirementsEnforced? = nil,
        locale: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.Locale? = nil,
        parentageLevel: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.ParentageLevel? = nil
    ) async throws(Amazon.SellingPartner.ProductTypeDefinitions.Failure) -> Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeDefinition {
        try await self.contract.productTypes.get(
            productType: self.productType,
            AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery(
                marketplaceIds: marketplaceIds,
                sellerId: sellerId,
                productTypeVersion: productTypeVersion,
                requirements: requirements,
                requirementsEnforced: requirementsEnforced,
                locale: locale,
                parentageLevel: parentageLevel
            )
        ).body
    }

    public func getReply(
        marketplaceIds: Amazon.SellingPartner.ProductTypeDefinitions.Joined<String>,
        sellerId: String? = nil,
        productTypeVersion: String? = nil,
        requirements: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.Requirements? = nil,
        requirementsEnforced: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.RequirementsEnforced? = nil,
        locale: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.Locale? = nil,
        parentageLevel: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.ParentageLevel? = nil
    ) async throws(Amazon.SellingPartner.ProductTypeDefinitions.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply.GetHeaders, Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeDefinition>
    {
        try await self.contract.productTypes.get(
            productType: self.productType,
            AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery(
                marketplaceIds: marketplaceIds,
                sellerId: sellerId,
                productTypeVersion: productTypeVersion,
                requirements: requirements,
                requirementsEnforced: requirementsEnforced,
                locale: locale,
                parentageLevel: parentageLevel
            )
        )
    }
}
