public import Amazon_Selling_Partner_Transfers_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.Transfers.Path {
    public struct Payouts: Sendable {
        package let contract: AmazonSellingPartnerTransfersContracts.API
    }
}

extension Amazon.`Selling Partner`.Transfers.Path {
    public var payouts: Amazon.`Selling Partner`.Transfers.Path.Payouts { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Transfers.Path.Payouts {
    public func list(
        marketplaceIds: Amazon.`Selling Partner`.Transfers.Joined<String>? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        payoutId: String? = nil,
        accountType: String? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.Transfers.Failure) -> Amazon.`Selling Partner`.Transfers.ListPayoutsResponse {
        try await self.contract.payouts.list(
            AmazonSellingPartnerTransfersContracts.API.Payouts.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                payoutId: payoutId,
                accountType: accountType,
                nextToken: nextToken
            )
        ).body
    }

    public func initiate(marketplaceId: String, accountType: String) async throws(Amazon.`Selling Partner`.Transfers.Failure) -> Amazon.`Selling Partner`.Transfers.InitiatePayoutResponse {
        try await self.contract.payouts.initiate(AmazonSellingPartnerTransfersContracts.API.Payouts.Request.Initiate(marketplaceId: marketplaceId, accountType: accountType)).body
    }

    public func listReply(
        marketplaceIds: Amazon.`Selling Partner`.Transfers.Joined<String>? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        payoutId: String? = nil,
        accountType: String? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.Transfers.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerTransfersContracts.API.Payouts.Reply.ListHeaders, Amazon.`Selling Partner`.Transfers.ListPayoutsResponse>
    {
        try await self.contract.payouts.list(
            AmazonSellingPartnerTransfersContracts.API.Payouts.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                payoutId: payoutId,
                accountType: accountType,
                nextToken: nextToken
            )
        )
    }

    public func initiateReply(
        marketplaceId: String,
        accountType: String
    ) async throws(Amazon.`Selling Partner`.Transfers.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerTransfersContracts.API.Payouts.Reply.InitiateHeaders, Amazon.`Selling Partner`.Transfers.InitiatePayoutResponse>
    {
        try await self.contract.payouts.initiate(AmazonSellingPartnerTransfersContracts.API.Payouts.Request.Initiate(marketplaceId: marketplaceId, accountType: accountType))
    }
}
