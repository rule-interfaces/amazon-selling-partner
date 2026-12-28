import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentExecutionDetailItem: Hashable, Sendable, JSON.Coded {
        @Named("Payment")
        public var payment: Amazon.SellingPartner.OrdersV0.Money
        @Named("PaymentMethod")
        public var paymentMethod: String
        @Named("AcquirerId")
        public var acquirerId: String?
        @Named("CardBrand")
        public var cardBrand: String?
        @Named("AuthorizationCode")
        public var authorizationCode: String?

        public init(payment: Amazon.SellingPartner.OrdersV0.Money, paymentMethod: String, acquirerId: String? = nil, cardBrand: String? = nil, authorizationCode: String? = nil) {
            self.payment = payment
            self.paymentMethod = paymentMethod
            self.acquirerId = acquirerId
            self.cardBrand = cardBrand
            self.authorizationCode = authorizationCode
        }
    }
}
