import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferListingCountType: Hashable, Sendable, JSON.Coded {
        @Named("Count")
        public var count: Int32
        public var condition: String

        public init(count: Int32, condition: String) {
            self.count = count
            self.condition = condition
        }
    }
}
