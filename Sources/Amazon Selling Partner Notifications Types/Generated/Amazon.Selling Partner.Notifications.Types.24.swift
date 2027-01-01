import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventBridgeResource: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var region: String
        @Named("accountId")
        public var accountId: String

        public init(name: String, region: String, accountId: String) {
            self.name = name
            self.region = region
            self.accountId = accountId
        }
    }
}
