public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueEnforcementAction: Hashable, Sendable, JSON.Coded {
        public var action: String

        public init(action: String) {
            self.action = action
        }
    }
}
