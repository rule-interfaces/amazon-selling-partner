public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dimensions: Hashable, Sendable, JSON.Coded {
        public var length: Double?
        public var width: Double?
        public var height: Double?
        public var unit: String?
        public var identifier: String?

        public init(length: Double? = nil, width: Double? = nil, height: Double? = nil, unit: String? = nil, identifier: String? = nil) {
            self.length = length
            self.width = width
            self.height = height
            self.unit = unit
            self.identifier = identifier
        }
    }
}
