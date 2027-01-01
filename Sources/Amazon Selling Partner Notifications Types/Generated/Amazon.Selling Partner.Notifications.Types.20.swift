import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventBridgeResourceSpecification: Hashable, Sendable, JSON.Coded {
        public var region: String
        @Named("accountId")
        public var accountId: String

        public init(region: String, accountId: String) {
            self.region = region
            self.accountId = accountId
        }
    }
}
