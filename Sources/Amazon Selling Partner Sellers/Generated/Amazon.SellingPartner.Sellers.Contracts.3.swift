public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerSellersContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var marketplaceParticipations: AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations { get }
            var account: AmazonSellingPartnerSellersContracts.API.Account { get }
        }
    }
}

extension AmazonSellingPartnerSellersContracts.API: HTTP.Interface {}
