import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weight: Hashable, Sendable, JSON.Coded {
        @Named("Value")
        public var value: Double
        @Named("Unit")
        public var unit: Amazon.`Selling Partner`.MerchantFulfillment.Weight.Unit

        public init(value: Double, unit: Amazon.`Selling Partner`.MerchantFulfillment.Weight.Unit) {
            self.value = value
            self.unit = unit
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Weight.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oz": .oz
            case "g": .g
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oz: "oz"
        case .g: "g"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Weight {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oz
        case g
        case other(String)
    }
}
