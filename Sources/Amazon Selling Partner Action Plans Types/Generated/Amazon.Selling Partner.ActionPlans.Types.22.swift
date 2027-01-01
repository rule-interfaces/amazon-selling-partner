import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItemStepReference: Hashable, Sendable, JSON.Coded {
        @Named("stepId")
        public var stepId: String
        @Named("attributeNames")
        public var attributeNames: [String]?

        public init(stepId: String, attributeNames: [String]? = nil) {
            self.stepId = stepId
            self.attributeNames = attributeNames
        }
    }
}
