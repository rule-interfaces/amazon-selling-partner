public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionPlanType: Hashable, Sendable, JSON.Coded {
        public var definition: Amazon.SellingPartner.ActionPlans.PlanDefinitionRef

        public init(definition: Amazon.SellingPartner.ActionPlans.PlanDefinitionRef) {
            self.definition = definition
        }
    }
}
