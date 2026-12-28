import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImpactDefinitionRef: Hashable, Sendable, JSON.Coded {
        @Named("impactDefinitionId")
        public var impactDefinitionId: String
        @Named("displayName")
        public var displayName: Amazon.SellingPartner.ActionItems.LocalizedText?

        public init(impactDefinitionId: String, displayName: Amazon.SellingPartner.ActionItems.LocalizedText? = nil) {
            self.impactDefinitionId = impactDefinitionId
            self.displayName = displayName
        }
    }
}
