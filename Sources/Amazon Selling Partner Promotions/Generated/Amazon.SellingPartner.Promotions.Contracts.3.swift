public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerPromotionsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var promotions: AmazonSellingPartnerPromotionsContracts.API.Promotions { get }
        }
    }
}

extension AmazonSellingPartnerPromotionsContracts.API: HTTP.Interface {}
