import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderPayment: Hashable, Sendable, JSON.Coded {
        @Named("paymentExecutions")
        public var paymentExecutions: [Amazon.`Selling Partner`.Orders.PaymentExecution]?

        public init(paymentExecutions: [Amazon.`Selling Partner`.Orders.PaymentExecution]? = nil) {
            self.paymentExecutions = paymentExecutions
        }
    }
}
