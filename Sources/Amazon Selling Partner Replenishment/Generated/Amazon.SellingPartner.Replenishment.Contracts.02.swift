public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            var search: AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search { get }
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics: HTTP.Interface {}
