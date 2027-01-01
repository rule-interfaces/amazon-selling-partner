public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageMeasurement: Hashable, Sendable, JSON.Coded {
        public var unit: Amazon.`Selling Partner`.Orders.UsageMeasurement.Unit
        public var value: Double

        public init(unit: Amazon.`Selling Partner`.Orders.UsageMeasurement.Unit, value: Double) {
            self.unit = unit
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.Orders.UsageMeasurement.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MILES": .miles
            case "KILOMETERS": .kilometers
            case "PERCENT": .percent
            case "COUNT": .count
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .miles: "MILES"
        case .kilometers: "KILOMETERS"
        case .percent: "PERCENT"
        case .count: "COUNT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Orders.UsageMeasurement {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case miles
        case kilometers
        case percent
        case count
        case other(String)
    }
}
