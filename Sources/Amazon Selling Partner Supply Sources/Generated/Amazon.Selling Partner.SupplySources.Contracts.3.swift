public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerSupplySourcesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var supplySources: AmazonSellingPartnerSupplySourcesContracts.API.SupplySources { get }
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API: HTTP.Interface {}
