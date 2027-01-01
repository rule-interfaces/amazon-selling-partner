import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolutionDefinitionRef: Hashable, Sendable, JSON.Coded {
        @Named("resolutionDefinitionId")
        public var resolutionDefinitionId: String

        public init(resolutionDefinitionId: String) {
            self.resolutionDefinitionId = resolutionDefinitionId
        }
    }
}
