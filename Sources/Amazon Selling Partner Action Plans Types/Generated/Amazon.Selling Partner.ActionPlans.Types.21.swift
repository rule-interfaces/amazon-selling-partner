import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItemTypeDefinition: Hashable, Sendable, JSON.Coded {
        @Named("typeDefinitionId")
        public var typeDefinitionId: String
        @Named("displayName")
        public var displayName: Amazon.`Selling Partner`.ActionPlans.LocalizedText

        public init(typeDefinitionId: String, displayName: Amazon.`Selling Partner`.ActionPlans.LocalizedText) {
            self.typeDefinitionId = typeDefinitionId
            self.displayName = displayName
        }
    }
}
