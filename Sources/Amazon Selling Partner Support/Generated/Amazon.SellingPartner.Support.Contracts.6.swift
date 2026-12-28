public import Amazon_Selling_Partner_Support_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Support.Path {
    public struct Case: Sendable {
        package let contract: AmazonSellingPartnerSupportContracts.API
        package let caseId: String
    }
}

extension Amazon.SellingPartner.Support.Path {
    public func `case`(_ caseId: String) -> Amazon.SellingPartner.Support.Path.Case { .init(contract: contract, caseId: caseId) }
}

extension Amazon.SellingPartner.Support.Path.Case {
    public func get() async throws(Amazon.SellingPartner.Support.Failure) -> Amazon.SellingPartner.Support.Case { try await self.contract.casesValue.get(caseId: self.caseId).body }

    public func getReply() async throws(Amazon.SellingPartner.Support.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.GetHeaders, Amazon.SellingPartner.Support.Case>
    {
        try await self.contract.casesValue.get(caseId: self.caseId)
    }
}
