import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectPayment: Hashable, Sendable, JSON.Coded {
        @Named("DirectPaymentType")
        public var directPaymentType: String?
        @Named("DirectPaymentAmount")
        public var directPaymentAmount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(directPaymentType: String? = nil, directPaymentAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil) {
            self.directPaymentType = directPaymentType
            self.directPaymentAmount = directPaymentAmount
        }
    }
}
