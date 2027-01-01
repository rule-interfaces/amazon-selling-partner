import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputDeclaration: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: Amazon.`Selling Partner`.ActionPlans.LocalizedText

        public init(displayName: Amazon.`Selling Partner`.ActionPlans.LocalizedText) {
            self.displayName = displayName
        }
    }
}
