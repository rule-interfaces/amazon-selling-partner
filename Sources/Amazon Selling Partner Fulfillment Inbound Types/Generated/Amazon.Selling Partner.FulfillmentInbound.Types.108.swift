public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WeightRange: Hashable, Sendable, JSON.Coded {
        public var maximum: Double
        public var minimum: Double
        public var unit: Amazon.`Selling Partner`.FulfillmentInbound.WeightRange.Unit

        public init(maximum: Double, minimum: Double, unit: Amazon.`Selling Partner`.FulfillmentInbound.WeightRange.Unit) {
            self.maximum = maximum
            self.minimum = minimum
            self.unit = unit
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.WeightRange.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LB": .lb
            case "KG": .kg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lb: "LB"
        case .kg: "KG"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.WeightRange {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lb
        case kg
        case other(String)
    }
}
