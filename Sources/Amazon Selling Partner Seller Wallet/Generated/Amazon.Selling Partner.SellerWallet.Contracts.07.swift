public import Amazon_Selling_Partner_Seller_Wallet_Types

extension Amazon.`Selling Partner`.SellerWallet {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API

        public init(_ api: AmazonSellingPartnerSellerWalletContracts.API) { contract = api }
    }
}
