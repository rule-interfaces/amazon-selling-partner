import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolutionDefinitionRef: Hashable, Sendable, JSON.Coded {
        @Named("resolutionDefinitionId")
        public var resolutionDefinitionId: String
        @Named("displayName")
        public var displayName: Amazon.`Selling Partner`.ActionItems.LocalizedText?

        public init(resolutionDefinitionId: String, displayName: Amazon.`Selling Partner`.ActionItems.LocalizedText? = nil) {
            self.resolutionDefinitionId = resolutionDefinitionId
            self.displayName = displayName
        }
    }
}
