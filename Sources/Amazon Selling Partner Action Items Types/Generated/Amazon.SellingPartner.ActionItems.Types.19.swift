import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EstimateDefinitionRef: Hashable, Sendable, JSON.Coded {
        @Named("estimateDefinitionId")
        public var estimateDefinitionId: String
        @Named("displayName")
        public var displayName: Amazon.SellingPartner.ActionItems.LocalizedText?

        public init(estimateDefinitionId: String, displayName: Amazon.SellingPartner.ActionItems.LocalizedText? = nil) {
            self.estimateDefinitionId = estimateDefinitionId
            self.displayName = displayName
        }
    }
}
