public import Amazon_Selling_Partner_Tokens_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Tokens.Path {
    public struct RestrictedDataToken: Sendable {
        package let contract: AmazonSellingPartnerTokensContracts.API
    }
}

extension Amazon.`Selling Partner`.Tokens.Path {
    public var restrictedDataToken: Amazon.`Selling Partner`.Tokens.Path.RestrictedDataToken { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Tokens.Path.RestrictedDataToken {
    public func create(
        restrictedResources: [Amazon.`Selling Partner`.Tokens.RestrictedResource],
        targetApplication: String? = nil
    ) async throws(Amazon.`Selling Partner`.Tokens.Failure) -> Amazon.`Selling Partner`.Tokens.CreateRestrictedDataTokenResponse {
        try await self.contract.restrictedDataToken.create(
            AmazonSellingPartnerTokensContracts.API.RestrictedDataToken.Request.Create(restrictedResources: restrictedResources, targetApplication: targetApplication)
        ).body
    }

    public func createReply(
        restrictedResources: [Amazon.`Selling Partner`.Tokens.RestrictedResource],
        targetApplication: String? = nil
    ) async throws(Amazon.`Selling Partner`.Tokens.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerTokensContracts.API.RestrictedDataToken.Reply.CreateHeaders, Amazon.`Selling Partner`.Tokens.CreateRestrictedDataTokenResponse>
    {
        try await self.contract.restrictedDataToken.create(
            AmazonSellingPartnerTokensContracts.API.RestrictedDataToken.Request.Create(restrictedResources: restrictedResources, targetApplication: targetApplication)
        )
    }
}
