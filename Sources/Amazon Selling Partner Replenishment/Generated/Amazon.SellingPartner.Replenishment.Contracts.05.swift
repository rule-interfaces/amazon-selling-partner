public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerReplenishmentContracts.API.Offers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            var search: AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search { get }
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics: HTTP.Interface {}
