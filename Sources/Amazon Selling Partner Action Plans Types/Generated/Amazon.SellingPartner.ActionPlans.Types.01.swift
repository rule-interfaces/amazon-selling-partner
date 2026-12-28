public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActionPlanResponse: Hashable, Sendable, JSON.Coded {
        public var plan: Amazon.SellingPartner.ActionPlans.ActionPlan

        public init(plan: Amazon.SellingPartner.ActionPlans.ActionPlan) {
            self.plan = plan
        }
    }
}
