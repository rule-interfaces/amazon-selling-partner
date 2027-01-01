public import Amazon_Selling_Partner_A_Plus_Content_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.APlusContent.Path {
    public struct ContentAsinValidations: Sendable {
        package let contract: AmazonSellingPartnerAPlusContentContracts.API
    }
}

extension Amazon.SellingPartner.APlusContent.Path {
    public var contentAsinValidations: Amazon.SellingPartner.APlusContent.Path.ContentAsinValidations { .init(contract: contract) }
}

extension Amazon.SellingPartner.APlusContent.Path.ContentAsinValidations {
    public func validate(
        marketplaceId: String,
        contentDocument: Amazon.SellingPartner.APlusContent.ContentDocument,
        asinSet: Amazon.SellingPartner.APlusContent.Joined<String>? = nil
    ) async throws(Amazon.SellingPartner.APlusContent.Failure) -> Amazon.SellingPartner.APlusContent.ValidateContentDocumentAsinRelationsResponse {
        try await self.contract.contentAsinValidations.validate(
            AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.ValidateQuery(marketplaceId: marketplaceId, asinSet: asinSet),
            AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.Validate(contentDocument: contentDocument)
        ).body
    }

    public func validateReply(
        marketplaceId: String,
        contentDocument: Amazon.SellingPartner.APlusContent.ContentDocument,
        asinSet: Amazon.SellingPartner.APlusContent.Joined<String>? = nil
    ) async throws(Amazon.SellingPartner.APlusContent.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Reply.ValidateHeaders,
            Amazon.SellingPartner.APlusContent.ValidateContentDocumentAsinRelationsResponse
        >
    {
        try await self.contract.contentAsinValidations.validate(
            AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.ValidateQuery(marketplaceId: marketplaceId, asinSet: asinSet),
            AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.Validate(contentDocument: contentDocument)
        )
    }
}
