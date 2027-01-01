public import Amazon_Selling_Partner_Seller_Wallet_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.SellerWallet.Path {
    public struct Accounts: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
    }
}

extension Amazon.`Selling Partner`.SellerWallet.Path {
    public var accounts: Amazon.`Selling Partner`.SellerWallet.Path.Accounts { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.SellerWallet.Path.Accounts {
    public func list(marketplaceId: String) async throws(Amazon.`Selling Partner`.SellerWallet.Failure) -> Amazon.`Selling Partner`.SellerWallet.BankAccountListing {
        try await self.contract.accounts.list(AmazonSellingPartnerSellerWalletContracts.API.Accounts.Request.ListQuery(marketplaceId: marketplaceId)).body
    }

    public func listReply(
        marketplaceId: String
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Accounts.Reply.ListHeaders, Amazon.`Selling Partner`.SellerWallet.BankAccountListing>
    {
        try await self.contract.accounts.list(AmazonSellingPartnerSellerWalletContracts.API.Accounts.Request.ListQuery(marketplaceId: marketplaceId))
    }
}
