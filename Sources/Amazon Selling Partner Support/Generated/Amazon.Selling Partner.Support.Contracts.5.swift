public import Amazon_Selling_Partner_Support_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Support.Path {
    public struct Cases: Sendable {
        package let contract: AmazonSellingPartnerSupportContracts.API
    }
}

extension Amazon.`Selling Partner`.Support.Path {
    public var cases: Amazon.`Selling Partner`.Support.Path.Cases { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Support.Path.Cases {
    public func list(
        sortOrder: AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List.SortOrder? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.Support.Failure) -> Amazon.`Selling Partner`.Support.ListCasesResult {
        try await self.contract.casesValue.list(AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List(sortOrder: sortOrder, maxResults: maxResults, nextToken: nextToken)).body
    }

    public func listReply(
        sortOrder: AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List.SortOrder? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.Support.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.ListHeaders, Amazon.`Selling Partner`.Support.ListCasesResult>
    {
        try await self.contract.casesValue.list(AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List(sortOrder: sortOrder, maxResults: maxResults, nextToken: nextToken))
    }
}
