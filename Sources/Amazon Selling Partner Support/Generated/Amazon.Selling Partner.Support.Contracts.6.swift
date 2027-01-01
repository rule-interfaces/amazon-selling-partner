public import Amazon_Selling_Partner_Support_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Support.Path {
    public struct Case: Sendable {
        package let contract: AmazonSellingPartnerSupportContracts.API
        package let caseId: String
    }
}

extension Amazon.`Selling Partner`.Support.Path {
    public func `case`(_ caseId: String) -> Amazon.`Selling Partner`.Support.Path.Case { .init(contract: contract, caseId: caseId) }
}

extension Amazon.`Selling Partner`.Support.Path.Case {
    public func get() async throws(Amazon.`Selling Partner`.Support.Failure) -> Amazon.`Selling Partner`.Support.Case { try await self.contract.casesValue.get(caseId: self.caseId).body }

    public func getReply() async throws(Amazon.`Selling Partner`.Support.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.GetHeaders, Amazon.`Selling Partner`.Support.Case>
    {
        try await self.contract.casesValue.get(caseId: self.caseId)
    }
}
