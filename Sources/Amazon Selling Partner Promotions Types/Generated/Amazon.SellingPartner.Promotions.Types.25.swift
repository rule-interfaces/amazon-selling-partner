public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var asin: String?
        public var sku: String?
        public var benefit: Amazon.SellingPartner.Promotions.ItemBenefit?
        public var budget: Amazon.SellingPartner.Promotions.Budget?

        public init(asin: String? = nil, sku: String? = nil, benefit: Amazon.SellingPartner.Promotions.ItemBenefit? = nil, budget: Amazon.SellingPartner.Promotions.Budget? = nil) {
            self.asin = asin
            self.sku = sku
            self.benefit = benefit
            self.budget = budget
        }
    }
}
