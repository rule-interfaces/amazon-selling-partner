public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerSellerWalletContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var accounts: AmazonSellingPartnerSellerWalletContracts.API.Accounts { get }
            var transferPreview: AmazonSellingPartnerSellerWalletContracts.API.TransferPreview { get }
            var transactions: AmazonSellingPartnerSellerWalletContracts.API.Transactions { get }
            var transferSchedules: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules { get }
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API: HTTP.Interface {}
