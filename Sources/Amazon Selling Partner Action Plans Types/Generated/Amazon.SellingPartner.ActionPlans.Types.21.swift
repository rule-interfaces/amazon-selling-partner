import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItemTypeDefinition: Hashable, Sendable, JSON.Coded {
        @Named("typeDefinitionId")
        public var typeDefinitionId: String
        @Named("displayName")
        public var displayName: Amazon.SellingPartner.ActionPlans.LocalizedText

        public init(typeDefinitionId: String, displayName: Amazon.SellingPartner.ActionPlans.LocalizedText) {
            self.typeDefinitionId = typeDefinitionId
            self.displayName = displayName
        }
    }
}
