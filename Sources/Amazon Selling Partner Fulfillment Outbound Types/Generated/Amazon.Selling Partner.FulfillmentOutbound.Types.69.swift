import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewDeliveryService: Hashable, Sendable, JSON.Coded {
        @Named("paymentOnDelivery")
        public var paymentOnDelivery: String?

        public init(paymentOnDelivery: String? = nil) {
            self.paymentOnDelivery = paymentOnDelivery
        }
    }
}
