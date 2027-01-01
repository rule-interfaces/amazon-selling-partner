import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemPicking: Hashable, Sendable, JSON.Coded {
        @Named("substitutionPreference")
        public var substitutionPreference: Amazon.`Selling Partner`.Orders.ItemSubstitutionPreference?

        public init(substitutionPreference: Amazon.`Selling Partner`.Orders.ItemSubstitutionPreference? = nil) {
            self.substitutionPreference = substitutionPreference
        }
    }
}
