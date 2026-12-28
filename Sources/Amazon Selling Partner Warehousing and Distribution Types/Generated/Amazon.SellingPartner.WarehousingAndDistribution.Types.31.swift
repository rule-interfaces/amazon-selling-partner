public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderIneligibilityReason: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var description: String

        public init(code: String, description: String) {
            self.code = code
            self.description = description
        }
    }
}
