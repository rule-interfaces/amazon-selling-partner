public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActionPlanResponse: Hashable, Sendable, JSON.Coded {
        public var plan: Amazon.`Selling Partner`.ActionPlans.ActionPlan

        public init(plan: Amazon.`Selling Partner`.ActionPlans.ActionPlan) {
            self.plan = plan
        }
    }
}
