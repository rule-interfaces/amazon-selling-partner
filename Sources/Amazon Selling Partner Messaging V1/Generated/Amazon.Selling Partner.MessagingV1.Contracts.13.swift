public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerMessagingV1Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var orders: AmazonSellingPartnerMessagingV1Contracts.API.Orders { get }
        }
    }
}

extension AmazonSellingPartnerMessagingV1Contracts.API: HTTP.Interface {}
