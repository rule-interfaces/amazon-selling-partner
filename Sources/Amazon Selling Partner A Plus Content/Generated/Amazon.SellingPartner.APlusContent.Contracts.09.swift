public import Amazon_Selling_Partner_A_Plus_Content_Types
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
        _ query: AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.ValidateQuery,
        _ request: AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.Validate
    ) async throws(Amazon.SellingPartner.APlusContent.Failure) -> Amazon.SellingPartner.APlusContent.ValidateContentDocumentAsinRelationsResponse {
        try await self.contract.contentAsinValidations.validate(query, request).body
    }

    public func validateReply(
        _ query: AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.ValidateQuery,
        _ request: AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.Validate
    ) async throws(Amazon.SellingPartner.APlusContent.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Reply.ValidateHeaders,
            Amazon.SellingPartner.APlusContent.ValidateContentDocumentAsinRelationsResponse
        >
    {
        try await self.contract.contentAsinValidations.validate(query, request)
    }
}
