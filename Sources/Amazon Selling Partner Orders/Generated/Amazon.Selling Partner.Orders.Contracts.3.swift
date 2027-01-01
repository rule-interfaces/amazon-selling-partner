public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerOrdersContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var orders: AmazonSellingPartnerOrdersContracts.API.Orders { get }
        }
    }
}

extension AmazonSellingPartnerOrdersContracts.API: HTTP.Interface {}
