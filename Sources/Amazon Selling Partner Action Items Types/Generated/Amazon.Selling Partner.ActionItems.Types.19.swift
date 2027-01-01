import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EstimateDefinitionRef: Hashable, Sendable, JSON.Coded {
        @Named("estimateDefinitionId")
        public var estimateDefinitionId: String
        @Named("displayName")
        public var displayName: Amazon.`Selling Partner`.ActionItems.LocalizedText?

        public init(estimateDefinitionId: String, displayName: Amazon.`Selling Partner`.ActionItems.LocalizedText? = nil) {
            self.estimateDefinitionId = estimateDefinitionId
            self.displayName = displayName
        }
    }
}
