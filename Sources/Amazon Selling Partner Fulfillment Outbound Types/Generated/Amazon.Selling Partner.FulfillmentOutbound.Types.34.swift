public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentOrder: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("receiveTime")
        public var receiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lineItems")
        public var lineItems: [Amazon.`Selling Partner`.FulfillmentOutbound.OrderLineItem]
        public var channel: String?
        public var status: String?
        @Named("statusUpdateTime")
        public var statusUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("fulfillmentConfiguration")
        public var fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.OrderResponseFulfillmentConfiguration?
        public var origin: Amazon.`Selling Partner`.FulfillmentOutbound.OrderOrigin?
        public var destination: Amazon.`Selling Partner`.FulfillmentOutbound.OrderDestination?
        public var shipments: [Amazon.`Selling Partner`.FulfillmentOutbound.Shipment]?
        @Named("paymentInformation")
        public var paymentInformation: Amazon.`Selling Partner`.FulfillmentOutbound.PaymentInformation?

        public init(
            orderId: String,
            receiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lineItems: [Amazon.`Selling Partner`.FulfillmentOutbound.OrderLineItem],
            channel: String? = nil,
            status: String? = nil,
            statusUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.OrderResponseFulfillmentConfiguration? = nil,
            origin: Amazon.`Selling Partner`.FulfillmentOutbound.OrderOrigin? = nil,
            destination: Amazon.`Selling Partner`.FulfillmentOutbound.OrderDestination? = nil,
            shipments: [Amazon.`Selling Partner`.FulfillmentOutbound.Shipment]? = nil,
            paymentInformation: Amazon.`Selling Partner`.FulfillmentOutbound.PaymentInformation? = nil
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
