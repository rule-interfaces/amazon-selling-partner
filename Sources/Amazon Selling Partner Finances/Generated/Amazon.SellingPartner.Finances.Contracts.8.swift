public import Amazon_Selling_Partner_Finances_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.Finances.Path {
    public struct Summary: Sendable {
        package let contract: AmazonSellingPartnerFinancesContracts.API
    }
}

extension Amazon.SellingPartner.Finances.Path {
    public var summary: Amazon.SellingPartner.Finances.Path.Summary { .init(contract: contract) }
}

extension Amazon.SellingPartner.Finances.Path.Summary {
    public func get(
        marketplaceIds: Amazon.SellingPartner.Finances.Joined<String>? = nil,
        accountType: String? = nil,
        relatedIdentifierName: String? = nil,
        relatedIdentifierValue: String? = nil,
        periodStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.Finances.Failure) -> Amazon.SellingPartner.Finances.SummaryResponse {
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
        marketplaceIds: Amazon.SellingPartner.Finances.Joined<String>? = nil,
        accountType: String? = nil,
        relatedIdentifierName: String? = nil,
        relatedIdentifierValue: String? = nil,
        periodStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.Finances.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerFinancesContracts.API.Summary.Reply.GetHeaders, Amazon.SellingPartner.Finances.SummaryResponse> {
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
