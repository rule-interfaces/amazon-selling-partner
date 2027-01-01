public import Amazon_Selling_Partner_Seller_Wallet_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.SellerWallet.Path {
    public struct Transaction: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
        package let transactionId: String
    }
}

extension Amazon.`Selling Partner`.SellerWallet.Path {
    public func transaction(_ transactionId: String) -> Amazon.`Selling Partner`.SellerWallet.Path.Transaction { .init(contract: contract, transactionId: transactionId) }
}

extension Amazon.`Selling Partner`.SellerWallet.Path.Transaction {
    public func get(marketplaceId: String) async throws(Amazon.`Selling Partner`.SellerWallet.Failure) -> Amazon.`Selling Partner`.SellerWallet.Transaction {
        try await self.contract.transactions.get(transactionId: self.transactionId, AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.GetQuery(marketplaceId: marketplaceId)).body
    }

    public func getReply(
        marketplaceId: String
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.GetHeaders, Amazon.`Selling Partner`.SellerWallet.Transaction>
    {
        try await self.contract.transactions.get(transactionId: self.transactionId, AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.GetQuery(marketplaceId: marketplaceId))
    }
}
