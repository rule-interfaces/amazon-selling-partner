public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Currency: Hashable, Sendable, JSON.Coded {
        public var value: JSON.Decimal
        public var unit: String

        public init(value: JSON.Decimal, unit: String) {
            self.value = value
            self.unit = unit
        }
    }
}
