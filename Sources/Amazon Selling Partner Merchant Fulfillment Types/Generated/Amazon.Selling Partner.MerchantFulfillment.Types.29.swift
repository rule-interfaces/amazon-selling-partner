public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Length: Hashable, Sendable, JSON.Coded {
        public var value: Double?
        public var unit: Amazon.`Selling Partner`.MerchantFulfillment.Length.Unit?

        public init(value: Double? = nil, unit: Amazon.`Selling Partner`.MerchantFulfillment.Length.Unit? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Length.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inches": .inches
            case "centimeters": .centimeters
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inches: "inches"
        case .centimeters: "centimeters"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Length {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inches
        case centimeters
        case other(String)
    }
}
