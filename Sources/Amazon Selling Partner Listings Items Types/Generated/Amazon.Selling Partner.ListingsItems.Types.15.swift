public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueEnforcements: Hashable, Sendable, JSON.Coded {
        public var actions: [Amazon.`Selling Partner`.ListingsItems.IssueEnforcementAction]
        public var exemption: Amazon.`Selling Partner`.ListingsItems.IssueExemption

        public init(actions: [Amazon.`Selling Partner`.ListingsItems.IssueEnforcementAction], exemption: Amazon.`Selling Partner`.ListingsItems.IssueExemption) {
            self.actions = actions
            self.exemption = exemption
        }
    }
}
