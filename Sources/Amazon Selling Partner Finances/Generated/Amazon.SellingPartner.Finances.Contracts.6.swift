public import Amazon_Selling_Partner_Finances_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.Finances.Path {
    public struct Transactions: Sendable {
        package let contract: AmazonSellingPartnerFinancesContracts.API
    }
}

extension Amazon.SellingPartner.Finances.Path {
    public var transactions: Amazon.SellingPartner.Finances.Path.Transactions { .init(contract: contract) }
}

extension Amazon.SellingPartner.Finances.Path.Transactions {
    public func list(
        postedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        postedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        marketplaceId: String? = nil,
        transactionStatus: String? = nil,
        relatedIdentifierName: String? = nil,
        relatedIdentifierValue: String? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.Finances.Failure) -> Amazon.SellingPartner.Finances.ListTransactionsResponse {
        try await self.contract.transactions.list(
            AmazonSellingPartnerFinancesContracts.API.Transactions.Request.ListQuery(
                postedAfter: postedAfter,
                postedBefore: postedBefore,
                marketplaceId: marketplaceId,
                transactionStatus: transactionStatus,
                relatedIdentifierName: relatedIdentifierName,
                relatedIdentifierValue: relatedIdentifierValue,
                nextToken: nextToken
            )
        ).body
    }

    public func listReply(
        postedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        postedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        marketplaceId: String? = nil,
        transactionStatus: String? = nil,
        relatedIdentifierName: String? = nil,
        relatedIdentifierValue: String? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.Finances.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFinancesContracts.API.Transactions.Reply.ListHeaders, Amazon.SellingPartner.Finances.ListTransactionsResponse>
    {
        try await self.contract.transactions.list(
            AmazonSellingPartnerFinancesContracts.API.Transactions.Request.ListQuery(
                postedAfter: postedAfter,
                postedBefore: postedBefore,
                marketplaceId: marketplaceId,
                transactionStatus: transactionStatus,
                relatedIdentifierName: relatedIdentifierName,
                relatedIdentifierValue: relatedIdentifierValue,
                nextToken: nextToken
            )
        )
    }
}
