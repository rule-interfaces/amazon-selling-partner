public import Amazon_Selling_Partner_Finances_V0_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.FinancesV0.Path {
    public struct FinancialEvents: Sendable {
        package let contract: AmazonSellingPartnerFinancesV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.FinancesV0.Path {
    public var financialEvents: Amazon.`Selling Partner`.FinancesV0.Path.FinancialEvents { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FinancesV0.Path.FinancialEvents {
    @available(*, deprecated, message: "Amazon removes it on 27 August 2027. Use Finances.")
    public func list(
        maxResultsPerPage: Int32? = nil,
        postedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        postedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FinancesV0.Failure) -> Amazon.`Selling Partner`.FinancesV0.ListFinancialEventsResponse {
        try await self.contract.financialEvents.list(
            AmazonSellingPartnerFinancesV0Contracts.API.FinancialEvents.Request.ListQuery(
                maxResultsPerPage: maxResultsPerPage,
                postedAfter: postedAfter,
                postedBefore: postedBefore,
                nextToken: nextToken
            )
        ).body
    }

    @available(*, deprecated, message: "Amazon removes it on 27 August 2027. Use Finances.")
    public func listReply(
        maxResultsPerPage: Int32? = nil,
        postedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        postedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FinancesV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFinancesV0Contracts.API.FinancialEvents.Reply.ListHeaders, Amazon.`Selling Partner`.FinancesV0.ListFinancialEventsResponse>
    {
        try await self.contract.financialEvents.list(
            AmazonSellingPartnerFinancesV0Contracts.API.FinancialEvents.Request.ListQuery(
                maxResultsPerPage: maxResultsPerPage,
                postedAfter: postedAfter,
                postedBefore: postedBefore,
                nextToken: nextToken
            )
        )
    }
}
