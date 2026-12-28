public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageOffsets: Hashable, Sendable, JSON.Coded {
        public var x: Amazon.SellingPartner.APlusContent.IntegerWithUnits
        public var y: Amazon.SellingPartner.APlusContent.IntegerWithUnits

        public init(x: Amazon.SellingPartner.APlusContent.IntegerWithUnits, y: Amazon.SellingPartner.APlusContent.IntegerWithUnits) {
            self.x = x
            self.y = y
        }
    }
}
