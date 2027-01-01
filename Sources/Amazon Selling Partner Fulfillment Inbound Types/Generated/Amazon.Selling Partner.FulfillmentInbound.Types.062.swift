public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weight: Hashable, Sendable, JSON.Coded {
        public var unit: Amazon.`Selling Partner`.FulfillmentInbound.Weight.Unit
        public var value: Double

        public init(unit: Amazon.`Selling Partner`.FulfillmentInbound.Weight.Unit, value: Double) {
            self.unit = unit
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Weight.Unit {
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

extension Amazon.`Selling Partner`.FulfillmentInbound.Weight {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lb
        case kg
        case other(String)
    }
}
