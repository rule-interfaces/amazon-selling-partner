public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInformation: Hashable, Sendable, JSON.Coded {
        public var payments: [Amazon.`Selling Partner`.FulfillmentOutbound.Payment]?

        public init(payments: [Amazon.`Selling Partner`.FulfillmentOutbound.Payment]? = nil) {
            self.payments = payments
        }
    }
}
