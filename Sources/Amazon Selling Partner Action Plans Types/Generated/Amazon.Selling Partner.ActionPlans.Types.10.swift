import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanReferences: Hashable, Sendable, JSON.Coded {
        @Named("actionItems")
        public var actionItems: [Amazon.`Selling Partner`.ActionPlans.ActionItemReference]?

        public init(actionItems: [Amazon.`Selling Partner`.ActionPlans.ActionItemReference]? = nil) {
            self.actionItems = actionItems
        }
    }
}
