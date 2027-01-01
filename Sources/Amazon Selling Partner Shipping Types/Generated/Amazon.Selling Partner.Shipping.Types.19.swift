public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weight: Hashable, Sendable, JSON.Coded {
        public var unit: Amazon.`Selling Partner`.Shipping.Weight.Unit
        public var value: Double

        public init(unit: Amazon.`Selling Partner`.Shipping.Weight.Unit, value: Double) {
            self.unit = unit
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.Shipping.Weight.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "g": .g
            case "kg": .kg
            case "oz": .oz
            case "lb": .lb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .g: "g"
        case .kg: "kg"
        case .oz: "oz"
        case .lb: "lb"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Shipping.Weight {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case g
        case kg
        case oz
        case lb
        case other(String)
    }
}
