public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageOffsets: Hashable, Sendable, JSON.Coded {
        public var x: Amazon.`Selling Partner`.APlusContent.IntegerWithUnits
        public var y: Amazon.`Selling Partner`.APlusContent.IntegerWithUnits

        public init(x: Amazon.`Selling Partner`.APlusContent.IntegerWithUnits, y: Amazon.`Selling Partner`.APlusContent.IntegerWithUnits) {
            self.x = x
            self.y = y
        }
    }
}
