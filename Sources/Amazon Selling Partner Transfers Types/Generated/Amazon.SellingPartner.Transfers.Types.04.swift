import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPaymentMethodsResponse: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethods")
        public var paymentMethods: [Amazon.SellingPartner.Transfers.PaymentMethodDetails]?

        public init(paymentMethods: [Amazon.SellingPartner.Transfers.PaymentMethodDetails]? = nil) {
            self.paymentMethods = paymentMethods
        }
    }
}
