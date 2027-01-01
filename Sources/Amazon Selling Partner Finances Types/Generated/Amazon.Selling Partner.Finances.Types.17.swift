import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payment: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethod")
        public var paymentMethod: String?
        @Named("accountTail")
        public var accountTail: String?

        public init(paymentMethod: String? = nil, accountTail: String? = nil) {
            self.paymentMethod = paymentMethod
            self.accountTail = accountTail
        }
    }
}
