public import Amazon_Selling_Partner_Seller_Wallet_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.SellerWallet.Path {
    public struct TransferSchedules: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
    }
}

extension Amazon.SellingPartner.SellerWallet.Path {
    public var transferSchedules: Amazon.SellingPartner.SellerWallet.Path.TransferSchedules { .init(contract: contract) }
}

extension Amazon.SellingPartner.SellerWallet.Path.TransferSchedules {
    public func list(
        accountId: String,
        marketplaceId: String,
        nextPageToken: String? = nil
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.TransferScheduleListing {
        try await self.contract.transferSchedules.list(
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.ListQuery(accountId: accountId, marketplaceId: marketplaceId, nextPageToken: nextPageToken)
        ).body
    }

    public func create(
        _ query: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateQuery,
        _ headers: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateHeaders,
        _ request: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.TransferSchedule {
        try await self.contract.transferSchedules.create(query, headers, request).body
    }

    public func update(
        _ query: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateQuery,
        _ headers: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateHeaders,
        _ request: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.TransferSchedule {
        try await self.contract.transferSchedules.update(query, headers, request).body
    }

    public func listReply(
        accountId: String,
        marketplaceId: String,
        nextPageToken: String? = nil
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.ListHeaders, Amazon.SellingPartner.SellerWallet.TransferScheduleListing>
    {
        try await self.contract.transferSchedules.list(
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.ListQuery(accountId: accountId, marketplaceId: marketplaceId, nextPageToken: nextPageToken)
        )
    }

    public func createReply(
        _ query: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateQuery,
        _ headers: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateHeaders,
        _ request: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.CreateHeaders, Amazon.SellingPartner.SellerWallet.TransferSchedule>
    {
        try await self.contract.transferSchedules.create(query, headers, request)
    }

    public func updateReply(
        _ query: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateQuery,
        _ headers: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateHeaders,
        _ request: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.UpdateHeaders, Amazon.SellingPartner.SellerWallet.TransferSchedule>
    {
        try await self.contract.transferSchedules.update(query, headers, request)
    }
}
