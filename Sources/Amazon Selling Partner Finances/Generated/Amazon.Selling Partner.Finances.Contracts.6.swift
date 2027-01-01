public import Amazon_Selling_Partner_Finances_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.Finances.Path {
    public struct Transactions: Sendable {
        package let contract: AmazonSellingPartnerFinancesContracts.API
    }
}

extension Amazon.`Selling Partner`.Finances.Path {
    public var transactions: Amazon.`Selling Partner`.Finances.Path.Transactions { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Finances.Path.Transactions {
    public func list(
        postedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        postedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        marketplaceId: String? = nil,
        transactionStatus: String? = nil,
        relatedIdentifierName: String? = nil,
        relatedIdentifierValue: String? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.Finances.Failure) -> Amazon.`Selling Partner`.Finances.ListTransactionsResponse {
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
    ) async throws(Amazon.`Selling Partner`.Finances.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFinancesContracts.API.Transactions.Reply.ListHeaders, Amazon.`Selling Partner`.Finances.ListTransactionsResponse>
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
