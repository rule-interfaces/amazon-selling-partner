public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFulfillmentInboundContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var inboundPlans: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans { get }
            var items: AmazonSellingPartnerFulfillmentInboundContracts.API.Items { get }
            var operations: AmazonSellingPartnerFulfillmentInboundContracts.API.Operations { get }
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API: HTTP.Interface {}
