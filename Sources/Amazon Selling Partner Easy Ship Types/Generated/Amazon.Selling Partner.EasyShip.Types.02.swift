public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weight: Hashable, Sendable, JSON.Coded {
        public var value: Double?
        public var unit: Amazon.`Selling Partner`.EasyShip.Weight.Unit?

        public init(value: Double? = nil, unit: Amazon.`Selling Partner`.EasyShip.Weight.Unit? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}

extension Amazon.`Selling Partner`.EasyShip.Weight.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "grams": .grams
            case "g": .g
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .grams: "grams"
        case .g: "g"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.EasyShip.Weight {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case grams
        case g
        case other(String)
    }
}
