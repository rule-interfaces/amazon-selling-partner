public import Amazon_Selling_Partner_Seller_Wallet_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.SellerWallet.Path.Account {
    public struct Balance: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
        package let accountId: String
    }
}

extension Amazon.`Selling Partner`.SellerWallet.Path.Account {
    public var balance: Amazon.`Selling Partner`.SellerWallet.Path.Account.Balance { .init(contract: contract, accountId: accountId) }
}

extension Amazon.`Selling Partner`.SellerWallet.Path.Account.Balance {
    public func list(marketplaceId: String) async throws(Amazon.`Selling Partner`.SellerWallet.Failure) -> Amazon.`Selling Partner`.SellerWallet.BalanceListing {
        try await self.contract.accounts.balance.list(accountId: self.accountId, AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Request.ListQuery(marketplaceId: marketplaceId)).body
    }

    public func listReply(
        marketplaceId: String
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Reply.ListHeaders, Amazon.`Selling Partner`.SellerWallet.BalanceListing>
    {
        try await self.contract.accounts.balance.list(accountId: self.accountId, AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Request.ListQuery(marketplaceId: marketplaceId))
    }
}
