public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dimensions: Hashable, Sendable, JSON.Coded {
        public var length: Double
        public var width: Double
        public var height: Double
        public var unit: Amazon.`Selling Partner`.Shipping.Dimensions.Unit

        public init(length: Double, width: Double, height: Double, unit: Amazon.`Selling Partner`.Shipping.Dimensions.Unit) {
            self.length = length
            self.width = width
            self.height = height
            self.unit = unit
        }
    }
}

extension Amazon.`Selling Partner`.Shipping.Dimensions.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN": .`in`
            case "CM": .cm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`in`: "IN"
        case .cm: "CM"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Shipping.Dimensions {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case cm
        case other(String)
    }
}
