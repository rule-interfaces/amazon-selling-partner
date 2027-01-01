public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFulfillmentOutboundContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var previews: AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews { get }
            var offers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers { get }
            var orders: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders { get }
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API: HTTP.Interface {}
