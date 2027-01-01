public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerReplenishmentContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SellingPartners: SellingPartners.Interface, Sendable {
        public protocol Interface {
            var metrics: AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics { get }
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners: HTTP.Interface {}
