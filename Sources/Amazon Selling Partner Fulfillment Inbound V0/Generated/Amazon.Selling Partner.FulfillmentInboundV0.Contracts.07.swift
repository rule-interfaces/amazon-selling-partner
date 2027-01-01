public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFulfillmentInboundV0Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var prepInstructions: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions { get }
            var shipments: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments { get }
            var shipmentItems: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems { get }
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API: HTTP.Interface {}
