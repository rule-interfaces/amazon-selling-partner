import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentExecution: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethod")
        public var paymentMethod: String?
        @Named("paymentAmount")
        public var paymentAmount: Amazon.`Selling Partner`.Orders.Money?
        @Named("acquirerId")
        public var acquirerId: String?
        @Named("cardBrand")
        public var cardBrand: String?
        @Named("authorizationCode")
        public var authorizationCode: String?

        public init(paymentMethod: String? = nil, paymentAmount: Amazon.`Selling Partner`.Orders.Money? = nil, acquirerId: String? = nil, cardBrand: String? = nil, authorizationCode: String? = nil) {
            self.paymentMethod = paymentMethod
            self.paymentAmount = paymentAmount
            self.acquirerId = acquirerId
            self.cardBrand = cardBrand
            self.authorizationCode = authorizationCode
        }
    }
}
