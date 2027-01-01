public import Amazon_Selling_Partner_Finances_V0_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.FinancesV0.Path {
    public struct FinancialEventGroups: Sendable {
        package let contract: AmazonSellingPartnerFinancesV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.FinancesV0.Path {
    public var financialEventGroups: Amazon.`Selling Partner`.FinancesV0.Path.FinancialEventGroups { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FinancesV0.Path.FinancialEventGroups {
    public func list(
        maxResultsPerPage: Int32? = nil,
        financialEventGroupStartedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        financialEventGroupStartedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FinancesV0.Failure) -> Amazon.`Selling Partner`.FinancesV0.ListFinancialEventGroupsResponse {
        try await self.contract.financialEventGroups.list(
            AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.Request.ListQuery(
                maxResultsPerPage: maxResultsPerPage,
                financialEventGroupStartedBefore: financialEventGroupStartedBefore,
                financialEventGroupStartedAfter: financialEventGroupStartedAfter,
                nextToken: nextToken
            )
        ).body
    }

    public func listReply(
        maxResultsPerPage: Int32? = nil,
        financialEventGroupStartedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        financialEventGroupStartedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FinancesV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.Reply.ListHeaders, Amazon.`Selling Partner`.FinancesV0.ListFinancialEventGroupsResponse>
    {
        try await self.contract.financialEventGroups.list(
            AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.Request.ListQuery(
                maxResultsPerPage: maxResultsPerPage,
                financialEventGroupStartedBefore: financialEventGroupStartedBefore,
                financialEventGroupStartedAfter: financialEventGroupStartedAfter,
                nextToken: nextToken
            )
        )
    }
}
