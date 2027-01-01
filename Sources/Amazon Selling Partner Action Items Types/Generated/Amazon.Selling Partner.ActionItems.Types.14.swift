import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImpactDefinitionRef: Hashable, Sendable, JSON.Coded {
        @Named("impactDefinitionId")
        public var impactDefinitionId: String
        @Named("displayName")
        public var displayName: Amazon.`Selling Partner`.ActionItems.LocalizedText?

        public init(impactDefinitionId: String, displayName: Amazon.`Selling Partner`.ActionItems.LocalizedText? = nil) {
            self.impactDefinitionId = impactDefinitionId
            self.displayName = displayName
        }
    }
}
