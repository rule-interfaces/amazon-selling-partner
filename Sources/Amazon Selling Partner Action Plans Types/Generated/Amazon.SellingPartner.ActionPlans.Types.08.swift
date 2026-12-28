public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItemResolutionRef: Hashable, Sendable, JSON.Coded {
        public var definition: Amazon.SellingPartner.ActionPlans.ResolutionDefinitionRef

        public init(definition: Amazon.SellingPartner.ActionPlans.ResolutionDefinitionRef) {
            self.definition = definition
        }
    }
}
