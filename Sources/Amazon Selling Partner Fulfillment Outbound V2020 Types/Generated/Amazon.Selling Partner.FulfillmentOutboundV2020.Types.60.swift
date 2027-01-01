public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weight: Hashable, Sendable, JSON.Coded {
        public var unit: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Weight.Unit
        public var value: String

        public init(unit: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Weight.Unit, value: String) {
            self.unit = unit
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Weight.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KG": .kg
            case "KILOGRAMS": .kilograms
            case "LB": .lb
            case "POUNDS": .pounds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kg: "KG"
        case .kilograms: "KILOGRAMS"
        case .lb: "LB"
        case .pounds: "POUNDS"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Weight {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kg
        case kilograms
        case lb
        case pounds
        case other(String)
    }
}
