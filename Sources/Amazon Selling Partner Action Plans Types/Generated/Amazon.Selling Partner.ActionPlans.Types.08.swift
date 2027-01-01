public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItemResolutionRef: Hashable, Sendable, JSON.Coded {
        public var definition: Amazon.`Selling Partner`.ActionPlans.ResolutionDefinitionRef

        public init(definition: Amazon.`Selling Partner`.ActionPlans.ResolutionDefinitionRef) {
            self.definition = definition
        }
    }
}
