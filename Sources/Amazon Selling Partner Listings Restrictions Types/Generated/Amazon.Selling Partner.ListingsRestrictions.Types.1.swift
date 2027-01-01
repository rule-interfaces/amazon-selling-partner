public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsRestrictions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionList: Hashable, Sendable, JSON.Coded {
        public var restrictions: [Amazon.`Selling Partner`.ListingsRestrictions.Restriction]

        public init(restrictions: [Amazon.`Selling Partner`.ListingsRestrictions.Restriction]) {
            self.restrictions = restrictions
        }
    }
}
