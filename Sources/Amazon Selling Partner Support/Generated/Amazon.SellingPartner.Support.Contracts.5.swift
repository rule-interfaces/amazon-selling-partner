public import Amazon_Selling_Partner_Support_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Support.Path {
    public struct Cases: Sendable {
        package let contract: AmazonSellingPartnerSupportContracts.API
    }
}

extension Amazon.SellingPartner.Support.Path {
    public var cases: Amazon.SellingPartner.Support.Path.Cases { .init(contract: contract) }
}

extension Amazon.SellingPartner.Support.Path.Cases {
    public func list(
        sortOrder: AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List.SortOrder? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.Support.Failure) -> Amazon.SellingPartner.Support.ListCasesResult {
        try await self.contract.casesValue.list(AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List(sortOrder: sortOrder, maxResults: maxResults, nextToken: nextToken)).body
    }

    public func listReply(
        sortOrder: AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List.SortOrder? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.Support.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.ListHeaders, Amazon.SellingPartner.Support.ListCasesResult> {
        try await self.contract.casesValue.list(AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List(sortOrder: sortOrder, maxResults: maxResults, nextToken: nextToken))
    }
}
