import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InitiatePayoutResponse: Hashable, Sendable, JSON.Coded {
        @Named("payoutReferenceId")
        public var payoutReferenceId: String

        public init(payoutReferenceId: String) {
            self.payoutReferenceId = payoutReferenceId
        }
    }
}
