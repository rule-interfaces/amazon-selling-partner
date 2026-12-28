public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueEnforcements: Hashable, Sendable, JSON.Coded {
        public var actions: [Amazon.SellingPartner.ListingsItems.IssueEnforcementAction]
        public var exemption: Amazon.SellingPartner.ListingsItems.IssueExemption

        public init(actions: [Amazon.SellingPartner.ListingsItems.IssueEnforcementAction], exemption: Amazon.SellingPartner.ListingsItems.IssueExemption) {
            self.actions = actions
            self.exemption = exemption
        }
    }
}
