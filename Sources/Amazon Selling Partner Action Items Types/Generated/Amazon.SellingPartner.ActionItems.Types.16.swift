import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolutionDefinitionRef: Hashable, Sendable, JSON.Coded {
        @Named("resolutionDefinitionId")
        public var resolutionDefinitionId: String
        @Named("displayName")
        public var displayName: Amazon.SellingPartner.ActionItems.LocalizedText?

        public init(resolutionDefinitionId: String, displayName: Amazon.SellingPartner.ActionItems.LocalizedText? = nil) {
            self.resolutionDefinitionId = resolutionDefinitionId
            self.displayName = displayName
        }
    }
}
