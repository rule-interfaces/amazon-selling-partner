public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageDimensions: Hashable, Sendable, JSON.Coded {
        public var width: Amazon.`Selling Partner`.APlusContent.IntegerWithUnits
        public var height: Amazon.`Selling Partner`.APlusContent.IntegerWithUnits

        public init(width: Amazon.`Selling Partner`.APlusContent.IntegerWithUnits, height: Amazon.`Selling Partner`.APlusContent.IntegerWithUnits) {
            self.width = width
            self.height = height
        }
    }
}
