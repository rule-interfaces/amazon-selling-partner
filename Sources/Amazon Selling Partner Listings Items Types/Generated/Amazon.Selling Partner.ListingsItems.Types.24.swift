import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuantityDiscountLevel: Hashable, Sendable, JSON.Coded {
        @Named("lowerBound")
        public var lowerBound: Int64
        public var value: String

        public init(lowerBound: Int64, value: String) {
            self.lowerBound = lowerBound
            self.value = value
        }
    }
}
