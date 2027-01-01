public import Amazon_Selling_Partner_A_Plus_Content_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.APlusContent.Path {
    public struct ContentAsinValidations: Sendable {
        package let contract: AmazonSellingPartnerAPlusContentContracts.API
    }
}

extension Amazon.`Selling Partner`.APlusContent.Path {
    public var contentAsinValidations: Amazon.`Selling Partner`.APlusContent.Path.ContentAsinValidations { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.APlusContent.Path.ContentAsinValidations {
    public func validate(
        marketplaceId: String,
        contentDocument: Amazon.`Selling Partner`.APlusContent.ContentDocument,
        asinSet: Amazon.`Selling Partner`.APlusContent.Joined<String>? = nil
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure) -> Amazon.`Selling Partner`.APlusContent.ValidateContentDocumentAsinRelationsResponse {
        try await self.contract.contentAsinValidations.validate(
            AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.ValidateQuery(marketplaceId: marketplaceId, asinSet: asinSet),
            AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.Validate(contentDocument: contentDocument)
        ).body
    }

    public func validateReply(
        marketplaceId: String,
        contentDocument: Amazon.`Selling Partner`.APlusContent.ContentDocument,
        asinSet: Amazon.`Selling Partner`.APlusContent.Joined<String>? = nil
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Reply.ValidateHeaders,
            Amazon.`Selling Partner`.APlusContent.ValidateContentDocumentAsinRelationsResponse
        >
    {
        try await self.contract.contentAsinValidations.validate(
            AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.ValidateQuery(marketplaceId: marketplaceId, asinSet: asinSet),
            AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.Validate(contentDocument: contentDocument)
        )
    }
}
