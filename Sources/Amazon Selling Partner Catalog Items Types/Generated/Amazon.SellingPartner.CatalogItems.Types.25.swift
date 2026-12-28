public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dimension: Hashable, Sendable, JSON.Coded {
        public var unit: String?
        public var value: Double?

        public init(unit: String? = nil, value: Double? = nil) {
            self.unit = unit
            self.value = value
        }
    }
}
