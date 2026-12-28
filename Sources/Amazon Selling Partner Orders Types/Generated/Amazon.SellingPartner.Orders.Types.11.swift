import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderPayment: Hashable, Sendable, JSON.Coded {
        @Named("paymentExecutions")
        public var paymentExecutions: [Amazon.SellingPartner.Orders.PaymentExecution]?

        public init(paymentExecutions: [Amazon.SellingPartner.Orders.PaymentExecution]? = nil) {
            self.paymentExecutions = paymentExecutions
        }
    }
}
