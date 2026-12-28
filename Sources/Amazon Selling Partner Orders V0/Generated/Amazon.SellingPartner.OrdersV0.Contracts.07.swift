public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerOrdersV0Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var orders: AmazonSellingPartnerOrdersV0Contracts.API.Orders { get }
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API: HTTP.Interface {}
