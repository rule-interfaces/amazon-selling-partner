public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ListingsRestrictions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionList: Hashable, Sendable, JSON.Coded {
        public var restrictions: [Amazon.SellingPartner.ListingsRestrictions.Restriction]

        public init(restrictions: [Amazon.SellingPartner.ListingsRestrictions.Restriction]) {
            self.restrictions = restrictions
        }
    }
}
