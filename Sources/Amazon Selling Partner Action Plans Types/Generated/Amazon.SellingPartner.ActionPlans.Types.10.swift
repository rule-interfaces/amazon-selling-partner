import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanReferences: Hashable, Sendable, JSON.Coded {
        @Named("actionItems")
        public var actionItems: [Amazon.SellingPartner.ActionPlans.ActionItemReference]?

        public init(actionItems: [Amazon.SellingPartner.ActionPlans.ActionItemReference]? = nil) {
            self.actionItems = actionItems
        }
    }
}
