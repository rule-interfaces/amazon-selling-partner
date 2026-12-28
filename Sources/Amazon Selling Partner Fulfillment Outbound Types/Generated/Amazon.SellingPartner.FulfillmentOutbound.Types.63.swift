import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemDeliveryService: Hashable, Sendable, JSON.Coded {
        @Named("paymentOnDelivery")
        public var paymentOnDelivery: Amazon.SellingPartner.FulfillmentOutbound.OrderLineItemPaymentOnDelivery?

        public init(paymentOnDelivery: Amazon.SellingPartner.FulfillmentOutbound.OrderLineItemPaymentOnDelivery? = nil) {
            self.paymentOnDelivery = paymentOnDelivery
        }
    }
}
