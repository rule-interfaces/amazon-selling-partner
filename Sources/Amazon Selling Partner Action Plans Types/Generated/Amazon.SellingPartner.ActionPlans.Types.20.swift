import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputDeclaration: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: Amazon.SellingPartner.ActionPlans.LocalizedText

        public init(displayName: Amazon.SellingPartner.ActionPlans.LocalizedText) {
            self.displayName = displayName
        }
    }
}
