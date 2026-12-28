import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanDefinitionRef: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: Amazon.SellingPartner.ActionPlans.LocalizedText
        @Named("planDefinitionId")
        public var planDefinitionId: String
        public var inputs: [String: Amazon.SellingPartner.ActionPlans.InputDeclaration]?

        public init(displayName: Amazon.SellingPartner.ActionPlans.LocalizedText, planDefinitionId: String, inputs: [String: Amazon.SellingPartner.ActionPlans.InputDeclaration]? = nil) {
            self.displayName = displayName
            self.planDefinitionId = planDefinitionId
            self.inputs = inputs
        }
    }
}
