public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageDimensions: Hashable, Sendable, JSON.Coded {
        public var width: Amazon.SellingPartner.APlusContent.IntegerWithUnits
        public var height: Amazon.SellingPartner.APlusContent.IntegerWithUnits

        public init(width: Amazon.SellingPartner.APlusContent.IntegerWithUnits, height: Amazon.SellingPartner.APlusContent.IntegerWithUnits) {
            self.width = width
            self.height = height
        }
    }
}
