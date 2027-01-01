public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegerWithUnits: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var units: String

        public init(value: Int64, units: String) {
            self.value = value
            self.units = units
        }
    }
}
