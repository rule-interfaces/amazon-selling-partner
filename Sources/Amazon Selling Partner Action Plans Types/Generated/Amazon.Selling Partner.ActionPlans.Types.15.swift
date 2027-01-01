import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanDefinitionRef: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: Amazon.`Selling Partner`.ActionPlans.LocalizedText
        @Named("planDefinitionId")
        public var planDefinitionId: String
        public var inputs: [String: Amazon.`Selling Partner`.ActionPlans.InputDeclaration]?

        public init(displayName: Amazon.`Selling Partner`.ActionPlans.LocalizedText, planDefinitionId: String, inputs: [String: Amazon.`Selling Partner`.ActionPlans.InputDeclaration]? = nil) {
            self.displayName = displayName
            self.planDefinitionId = planDefinitionId
            self.inputs = inputs
        }
    }
}
