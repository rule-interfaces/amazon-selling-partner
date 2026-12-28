public import Amazon_Selling_Partner_Seller_Wallet_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.SellerWallet.Path {
    public struct Account: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
        package let accountId: String
    }
}

extension Amazon.SellingPartner.SellerWallet.Path {
    public func account(_ accountId: String) -> Amazon.SellingPartner.SellerWallet.Path.Account { .init(contract: contract, accountId: accountId) }
}

extension Amazon.SellingPartner.SellerWallet.Path.Account {
    public func get(marketplaceId: String) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.BankAccount {
        try await self.contract.accounts.get(accountId: self.accountId, AmazonSellingPartnerSellerWalletContracts.API.Accounts.Request.GetQuery(marketplaceId: marketplaceId)).body
    }

    public func getReply(
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Accounts.Reply.GetHeaders, Amazon.SellingPartner.SellerWallet.BankAccount>
    {
        try await self.contract.accounts.get(accountId: self.accountId, AmazonSellingPartnerSellerWalletContracts.API.Accounts.Request.GetQuery(marketplaceId: marketplaceId))
    }
}
