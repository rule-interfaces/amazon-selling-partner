public import Amazon_Selling_Partner_Seller_Wallet_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.SellerWallet.Path {
    public struct Transactions: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
    }
}

extension Amazon.SellingPartner.SellerWallet.Path {
    public var transactions: Amazon.SellingPartner.SellerWallet.Path.Transactions { .init(contract: contract) }
}

extension Amazon.SellingPartner.SellerWallet.Path.Transactions {
    public func list(
        accountId: String,
        marketplaceId: String,
        nextPageToken: String? = nil
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.TransactionListing {
        try await self.contract.transactions.list(
            AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.ListQuery(accountId: accountId, marketplaceId: marketplaceId, nextPageToken: nextPageToken)
        ).body
    }

    public func create(
        _ query: AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateQuery,
        _ headers: AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateHeaders,
        _ request: AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.Create
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.CreateTransactionResponse {
        try await self.contract.transactions.create(query, headers, request).body
    }

    public func listReply(
        accountId: String,
        marketplaceId: String,
        nextPageToken: String? = nil
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.ListHeaders, Amazon.SellingPartner.SellerWallet.TransactionListing>
    {
        try await self.contract.transactions.list(
            AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.ListQuery(accountId: accountId, marketplaceId: marketplaceId, nextPageToken: nextPageToken)
        )
    }

    public func createReply(
        _ query: AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateQuery,
        _ headers: AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateHeaders,
        _ request: AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.Create
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.CreateHeaders, Amazon.SellingPartner.SellerWallet.CreateTransactionResponse>
    {
        try await self.contract.transactions.create(query, headers, request)
    }
}
