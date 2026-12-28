public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountThreshold: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var currency: Amazon.SellingPartner.Promotions.Currency

        public init(type: String, currency: Amazon.SellingPartner.Promotions.Currency) {
            self.type = type
            self.currency = currency
        }
    }
}
