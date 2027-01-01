public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionPlanType: Hashable, Sendable, JSON.Coded {
        public var definition: Amazon.`Selling Partner`.ActionPlans.PlanDefinitionRef

        public init(definition: Amazon.`Selling Partner`.ActionPlans.PlanDefinitionRef) {
            self.definition = definition
        }
    }
}
