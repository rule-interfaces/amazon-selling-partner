public import Amazon_Selling_Partner_Seller_Wallet_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.SellerWallet.Path {
    public struct Accounts: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
    }
}

extension Amazon.SellingPartner.SellerWallet.Path {
    public var accounts: Amazon.SellingPartner.SellerWallet.Path.Accounts { .init(contract: contract) }
}

extension Amazon.SellingPartner.SellerWallet.Path.Accounts {
    public func list(marketplaceId: String) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.BankAccountListing {
        try await self.contract.accounts.list(AmazonSellingPartnerSellerWalletContracts.API.Accounts.Request.ListQuery(marketplaceId: marketplaceId)).body
    }

    public func listReply(
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Accounts.Reply.ListHeaders, Amazon.SellingPartner.SellerWallet.BankAccountListing>
    {
        try await self.contract.accounts.list(AmazonSellingPartnerSellerWalletContracts.API.Accounts.Request.ListQuery(marketplaceId: marketplaceId))
    }
}
