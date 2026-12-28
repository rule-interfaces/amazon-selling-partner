public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimilarItems: Hashable, Sendable, JSON.Coded {
        public var items: [Amazon.SellingPartner.ProductPricing.Item]?

        public init(items: [Amazon.SellingPartner.ProductPricing.Item]? = nil) {
            self.items = items
        }
    }
}
