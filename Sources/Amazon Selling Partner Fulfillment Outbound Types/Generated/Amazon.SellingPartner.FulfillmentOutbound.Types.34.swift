public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentOrder: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("receiveTime")
        public var receiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lineItems")
        public var lineItems: [Amazon.SellingPartner.FulfillmentOutbound.OrderLineItem]
        public var channel: String?
        public var status: String?
        @Named("statusUpdateTime")
        public var statusUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("fulfillmentConfiguration")
        public var fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.OrderResponseFulfillmentConfiguration?
        public var origin: Amazon.SellingPartner.FulfillmentOutbound.OrderOrigin?
        public var destination: Amazon.SellingPartner.FulfillmentOutbound.OrderDestination?
        public var shipments: [Amazon.SellingPartner.FulfillmentOutbound.Shipment]?
        @Named("paymentInformation")
        public var paymentInformation: Amazon.SellingPartner.FulfillmentOutbound.PaymentInformation?

        public init(
            orderId: String,
            receiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lineItems: [Amazon.SellingPartner.FulfillmentOutbound.OrderLineItem],
            channel: String? = nil,
            status: String? = nil,
            statusUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.OrderResponseFulfillmentConfiguration? = nil,
            origin: Amazon.SellingPartner.FulfillmentOutbound.OrderOrigin? = nil,
            destination: Amazon.SellingPartner.FulfillmentOutbound.OrderDestination? = nil,
            shipments: [Amazon.SellingPartner.FulfillmentOutbound.Shipment]? = nil,
            paymentInformation: Amazon.SellingPartner.FulfillmentOutbound.PaymentInformation? = nil
        ) {
            self.orderId = orderId
            self.receiveTime = receiveTime
            self.lineItems = lineItems
            self.channel = channel
            self.status = status
            self.statusUpdateTime = statusUpdateTime
            self.fulfillmentConfiguration = fulfillmentConfiguration
            self.origin = origin
            self.destination = destination
            self.shipments = shipments
            self.paymentInformation = paymentInformation
        }
    }
}
