import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepDefinitionRef: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: Amazon.SellingPartner.ActionPlans.LocalizedText
        @Named("stepDefinitionId")
        public var stepDefinitionId: String
        public var inputs: [String: Amazon.SellingPartner.ActionPlans.InputDeclaration]?
        public var outputs: [String: Amazon.SellingPartner.ActionPlans.InputDeclaration]?

        public init(
            displayName: Amazon.SellingPartner.ActionPlans.LocalizedText,
            stepDefinitionId: String,
            inputs: [String: Amazon.SellingPartner.ActionPlans.InputDeclaration]? = nil,
            outputs: [String: Amazon.SellingPartner.ActionPlans.InputDeclaration]? = nil
        ) {
            self.displayName = displayName
            self.stepDefinitionId = stepDefinitionId
            self.inputs = inputs
            self.outputs = outputs
        }
    }
}
