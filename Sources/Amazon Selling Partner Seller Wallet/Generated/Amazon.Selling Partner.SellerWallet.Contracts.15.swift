public import Amazon_Selling_Partner_Seller_Wallet_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.SellerWallet.Path {
    public struct TransferSchedule: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
        package let transferScheduleId: String
    }
}

extension Amazon.`Selling Partner`.SellerWallet.Path {
    public func transferSchedule(_ transferScheduleId: String) -> Amazon.`Selling Partner`.SellerWallet.Path.TransferSchedule { .init(contract: contract, transferScheduleId: transferScheduleId) }
}

extension Amazon.`Selling Partner`.SellerWallet.Path.TransferSchedule {
    public func get(marketplaceId: String) async throws(Amazon.`Selling Partner`.SellerWallet.Failure) -> Amazon.`Selling Partner`.SellerWallet.TransferSchedule {
        try await self.contract.transferSchedules.get(
            transferScheduleId: self.transferScheduleId,
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.GetQuery(marketplaceId: marketplaceId)
        ).body
    }

    public func delete(marketplaceId: String) async throws(Amazon.`Selling Partner`.SellerWallet.Failure) -> Amazon.`Selling Partner`.SellerWallet.DeleteTransferSchedule {
        try await self.contract.transferSchedules.delete(
            transferScheduleId: self.transferScheduleId,
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.DeleteQuery(marketplaceId: marketplaceId)
        ).body
    }

    public func getReply(
        marketplaceId: String
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.GetHeaders, Amazon.`Selling Partner`.SellerWallet.TransferSchedule>
    {
        try await self.contract.transferSchedules.get(
            transferScheduleId: self.transferScheduleId,
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.GetQuery(marketplaceId: marketplaceId)
        )
    }

    public func deleteReply(
        marketplaceId: String
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.DeleteHeaders, Amazon.`Selling Partner`.SellerWallet.DeleteTransferSchedule>
    {
        try await self.contract.transferSchedules.delete(
            transferScheduleId: self.transferScheduleId,
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.DeleteQuery(marketplaceId: marketplaceId)
        )
    }
}
