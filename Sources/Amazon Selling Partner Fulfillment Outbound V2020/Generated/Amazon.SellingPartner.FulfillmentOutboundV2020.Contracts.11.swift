public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var fulfillmentOrders: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders { get }
            var deliveryOffers: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.DeliveryOffers { get }
            var tracking: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking { get }
            var returnReasonCodes: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.ReturnReasonCodes { get }
            var features: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features { get }
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API: HTTP.Interface {}
