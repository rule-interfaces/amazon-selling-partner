import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemDeliveryService: Hashable, Sendable, JSON.Coded {
        @Named("paymentOnDelivery")
        public var paymentOnDelivery: Amazon.`Selling Partner`.FulfillmentOutbound.OrderLineItemPaymentOnDelivery?

        public init(paymentOnDelivery: Amazon.`Selling Partner`.FulfillmentOutbound.OrderLineItemPaymentOnDelivery? = nil) {
            self.paymentOnDelivery = paymentOnDelivery
        }
    }
}
