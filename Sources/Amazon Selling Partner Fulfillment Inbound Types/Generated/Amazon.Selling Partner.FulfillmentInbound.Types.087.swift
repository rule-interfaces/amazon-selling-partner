public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Currency: Hashable, Sendable, JSON.Coded {
        public var amount: JSON.Decimal
        public var code: String

        public init(amount: JSON.Decimal, code: String) {
            self.amount = amount
            self.code = code
        }
    }
}
