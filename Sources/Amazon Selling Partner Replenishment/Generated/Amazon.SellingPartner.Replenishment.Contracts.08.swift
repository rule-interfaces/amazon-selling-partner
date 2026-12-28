public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerReplenishmentContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var sellingPartners: AmazonSellingPartnerReplenishmentContracts.API.SellingPartners { get }
            var offers: AmazonSellingPartnerReplenishmentContracts.API.Offers { get }
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API: HTTP.Interface {}
