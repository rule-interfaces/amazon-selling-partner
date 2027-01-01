public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var asin: String?
        public var sku: String?
        public var benefit: Amazon.`Selling Partner`.Promotions.ItemBenefit?
        public var budget: Amazon.`Selling Partner`.Promotions.Budget?

        public init(asin: String? = nil, sku: String? = nil, benefit: Amazon.`Selling Partner`.Promotions.ItemBenefit? = nil, budget: Amazon.`Selling Partner`.Promotions.Budget? = nil) {
            self.asin = asin
            self.sku = sku
            self.benefit = benefit
            self.budget = budget
        }
    }
}
