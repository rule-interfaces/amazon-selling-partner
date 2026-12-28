public import Amazon_Selling_Partner_Seller_Wallet_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.SellerWallet.Path.Account {
    public struct Balance: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
        package let accountId: String
    }
}

extension Amazon.SellingPartner.SellerWallet.Path.Account {
    public var balance: Amazon.SellingPartner.SellerWallet.Path.Account.Balance { .init(contract: contract, accountId: accountId) }
}

extension Amazon.SellingPartner.SellerWallet.Path.Account.Balance {
    public func list(marketplaceId: String) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.BalanceListing {
        try await self.contract.accounts.balance.list(accountId: self.accountId, AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Request.ListQuery(marketplaceId: marketplaceId)).body
    }

    public func listReply(
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Reply.ListHeaders, Amazon.SellingPartner.SellerWallet.BalanceListing>
    {
        try await self.contract.accounts.balance.list(accountId: self.accountId, AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Request.ListQuery(marketplaceId: marketplaceId))
    }
}
