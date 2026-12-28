public import Amazon_Selling_Partner_Tokens_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Tokens.Path {
    public struct RestrictedDataToken: Sendable {
        package let contract: AmazonSellingPartnerTokensContracts.API
    }
}

extension Amazon.SellingPartner.Tokens.Path {
    public var restrictedDataToken: Amazon.SellingPartner.Tokens.Path.RestrictedDataToken { .init(contract: contract) }
}

extension Amazon.SellingPartner.Tokens.Path.RestrictedDataToken {
    public func create(
        restrictedResources: [Amazon.SellingPartner.Tokens.RestrictedResource],
        targetApplication: String? = nil
    ) async throws(Amazon.SellingPartner.Tokens.Failure) -> Amazon.SellingPartner.Tokens.CreateRestrictedDataTokenResponse {
        try await self.contract.restrictedDataToken.create(
            AmazonSellingPartnerTokensContracts.API.RestrictedDataToken.Request.Create(restrictedResources: restrictedResources, targetApplication: targetApplication)
        ).body
    }

    public func createReply(
        restrictedResources: [Amazon.SellingPartner.Tokens.RestrictedResource],
        targetApplication: String? = nil
    ) async throws(Amazon.SellingPartner.Tokens.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerTokensContracts.API.RestrictedDataToken.Reply.CreateHeaders, Amazon.SellingPartner.Tokens.CreateRestrictedDataTokenResponse>
    {
        try await self.contract.restrictedDataToken.create(
            AmazonSellingPartnerTokensContracts.API.RestrictedDataToken.Request.Create(restrictedResources: restrictedResources, targetApplication: targetApplication)
        )
    }
}
