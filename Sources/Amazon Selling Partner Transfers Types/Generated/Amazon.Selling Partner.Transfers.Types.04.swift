import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPaymentMethodsResponse: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethods")
        public var paymentMethods: [Amazon.`Selling Partner`.Transfers.PaymentMethodDetails]?

        public init(paymentMethods: [Amazon.`Selling Partner`.Transfers.PaymentMethodDetails]? = nil) {
            self.paymentMethods = paymentMethods
        }
    }
}
