public import Amazon_Selling_Partner_Finances_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.Finances.Path {
    public struct Balances: Sendable {
        package let contract: AmazonSellingPartnerFinancesContracts.API
    }
}

extension Amazon.SellingPartner.Finances.Path {
    public var balances: Amazon.SellingPartner.Finances.Path.Balances { .init(contract: contract) }
}

extension Amazon.SellingPartner.Finances.Path.Balances {
    public func list(
        marketplaceIds: Amazon.SellingPartner.Finances.Joined<String>? = nil,
        balanceType: String? = nil,
        accountType: String? = nil,
        asOfDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.Finances.Failure) -> Amazon.SellingPartner.Finances.ListBalancesResponse {
        try await self.contract.balances.list(
            AmazonSellingPartnerFinancesContracts.API.Balances.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                balanceType: balanceType,
                accountType: accountType,
                asOfDate: asOfDate,
                nextToken: nextToken
            )
        ).body
    }

    public func listReply(
        marketplaceIds: Amazon.SellingPartner.Finances.Joined<String>? = nil,
        balanceType: String? = nil,
        accountType: String? = nil,
        asOfDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.Finances.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFinancesContracts.API.Balances.Reply.ListHeaders, Amazon.SellingPartner.Finances.ListBalancesResponse>
    {
        try await self.contract.balances.list(
            AmazonSellingPartnerFinancesContracts.API.Balances.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                balanceType: balanceType,
                accountType: accountType,
                asOfDate: asOfDate,
                nextToken: nextToken
            )
        )
    }
}
