public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemIdentifier: Hashable, Sendable, JSON.Coded {
        public var asin: String?
        public var sku: String?

        public init(asin: String? = nil, sku: String? = nil) {
            self.asin = asin
            self.sku = sku
        }
    }
}
