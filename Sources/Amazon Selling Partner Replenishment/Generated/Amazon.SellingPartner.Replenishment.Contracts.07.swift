public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerReplenishmentContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Offers: Offers.Interface, Sendable {
        public protocol Interface {
            var metrics: AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics { get }
            var search: AmazonSellingPartnerReplenishmentContracts.API.Offers.Search { get }
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.Offers: HTTP.Interface {}
