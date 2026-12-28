public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInformation: Hashable, Sendable, JSON.Coded {
        public var payments: [Amazon.SellingPartner.FulfillmentOutbound.Payment]?

        public init(payments: [Amazon.SellingPartner.FulfillmentOutbound.Payment]? = nil) {
            self.payments = payments
        }
    }
}
