public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimilarItems: Hashable, Sendable, JSON.Coded {
        public var items: [Amazon.`Selling Partner`.ProductPricing.Item]?

        public init(items: [Amazon.`Selling Partner`.ProductPricing.Item]? = nil) {
            self.items = items
        }
    }
}
