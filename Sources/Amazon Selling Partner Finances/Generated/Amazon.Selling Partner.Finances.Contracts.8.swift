public import Amazon_Selling_Partner_Finances_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.Finances.Path {
    public struct Summary: Sendable {
        package let contract: AmazonSellingPartnerFinancesContracts.API
    }
}

extension Amazon.`Selling Partner`.Finances.Path {
    public var summary: Amazon.`Selling Partner`.Finances.Path.Summary { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Finances.Path.Summary {
    public func get(
        marketplaceIds: Amazon.`Selling Partner`.Finances.Joined<String>? = nil,
        accountType: String? = nil,
        relatedIdentifierName: String? = nil,
        relatedIdentifierValue: String? = nil,
        periodStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.Finances.Failure) -> Amazon.`Selling Partner`.Finances.SummaryResponse {
        try await self.contract.summary.get(
            AmazonSellingPartnerFinancesContracts.API.Summary.Request.GetQuery(
                marketplaceIds: marketplaceIds,
                accountType: accountType,
                relatedIdentifierName: relatedIdentifierName,
                relatedIdentifierValue: relatedIdentifierValue,
                periodStart: periodStart,
                periodEnd: periodEnd,
                nextToken: nextToken
            )
        ).body
    }

    public func getReply(
        marketplaceIds: Amazon.`Selling Partner`.Finances.Joined<String>? = nil,
        accountType: String? = nil,
        relatedIdentifierName: String? = nil,
        relatedIdentifierValue: String? = nil,
        periodStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.Finances.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFinancesContracts.API.Summary.Reply.GetHeaders, Amazon.`Selling Partner`.Finances.SummaryResponse>
    {
        try await self.contract.summary.get(
            AmazonSellingPartnerFinancesContracts.API.Summary.Request.GetQuery(
                marketplaceIds: marketplaceIds,
                accountType: accountType,
                relatedIdentifierName: relatedIdentifierName,
                relatedIdentifierValue: relatedIdentifierValue,
                periodStart: periodStart,
                periodEnd: periodEnd,
                nextToken: nextToken
            )
        )
    }
}
