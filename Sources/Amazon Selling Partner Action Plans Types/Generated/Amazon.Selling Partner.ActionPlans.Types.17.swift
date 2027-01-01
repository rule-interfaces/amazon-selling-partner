import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepDefinitionRef: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: Amazon.`Selling Partner`.ActionPlans.LocalizedText
        @Named("stepDefinitionId")
        public var stepDefinitionId: String
        public var inputs: [String: Amazon.`Selling Partner`.ActionPlans.InputDeclaration]?
        public var outputs: [String: Amazon.`Selling Partner`.ActionPlans.InputDeclaration]?

        public init(
            displayName: Amazon.`Selling Partner`.ActionPlans.LocalizedText,
            stepDefinitionId: String,
            inputs: [String: Amazon.`Selling Partner`.ActionPlans.InputDeclaration]? = nil,
            outputs: [String: Amazon.`Selling Partner`.ActionPlans.InputDeclaration]? = nil
        ) {
            self.displayName = displayName
            self.stepDefinitionId = stepDefinitionId
            self.inputs = inputs
            self.outputs = outputs
        }
    }
}
