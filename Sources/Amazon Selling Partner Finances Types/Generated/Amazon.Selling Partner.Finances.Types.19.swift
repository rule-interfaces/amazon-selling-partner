import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionDetails: Hashable, Sendable, JSON.Coded {
        @Named("paymentEventId")
        public var paymentEventId: String?
        @Named("redemptionCount")
        public var redemptionCount: Int64?

        public init(paymentEventId: String? = nil, redemptionCount: Int64? = nil) {
            self.paymentEventId = paymentEventId
            self.redemptionCount = redemptionCount
        }
    }
}
