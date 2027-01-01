public import Amazon_Selling_Partner_Support_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Support.Path.Case {
    public struct Contacts: Sendable {
        package let contract: AmazonSellingPartnerSupportContracts.API
        package let caseId: String
    }
}

extension Amazon.`Selling Partner`.Support.Path.Case {
    public var contacts: Amazon.`Selling Partner`.Support.Path.Case.Contacts { .init(contract: contract, caseId: caseId) }
}

extension Amazon.`Selling Partner`.Support.Path.Case.Contacts {
    public func list(
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        sortOrder: AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Request.ListQuery.SortOrder? = nil
    ) async throws(Amazon.`Selling Partner`.Support.Failure) -> Amazon.`Selling Partner`.Support.ListContactsResult {
        try await self.contract.casesValue.contacts.list(
            caseId: self.caseId,
            AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Request.ListQuery(maxResults: maxResults, nextToken: nextToken, sortOrder: sortOrder)
        ).body
    }

    public func listReply(
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        sortOrder: AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Request.ListQuery.SortOrder? = nil
    ) async throws(Amazon.`Selling Partner`.Support.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Reply.ListHeaders, Amazon.`Selling Partner`.Support.ListContactsResult>
    {
        try await self.contract.casesValue.contacts.list(
            caseId: self.caseId,
            AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Request.ListQuery(maxResults: maxResults, nextToken: nextToken, sortOrder: sortOrder)
        )
    }
}
