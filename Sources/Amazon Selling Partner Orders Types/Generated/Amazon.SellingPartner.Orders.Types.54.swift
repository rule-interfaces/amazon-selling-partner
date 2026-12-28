import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemPicking: Hashable, Sendable, JSON.Coded {
        @Named("substitutionPreference")
        public var substitutionPreference: Amazon.SellingPartner.Orders.ItemSubstitutionPreference?

        public init(substitutionPreference: Amazon.SellingPartner.Orders.ItemSubstitutionPreference? = nil) {
            self.substitutionPreference = substitutionPreference
        }
    }
}
