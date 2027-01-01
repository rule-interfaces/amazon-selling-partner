import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Party: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?

        public init(accountId: String? = nil) {
            self.accountId = accountId
        }
    }
}
