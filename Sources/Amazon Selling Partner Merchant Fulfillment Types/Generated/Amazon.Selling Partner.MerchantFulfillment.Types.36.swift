import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelDimensions: Hashable, Sendable, JSON.Coded {
        @Named("Length")
        public var length: Double
        @Named("Width")
        public var width: Double
        @Named("Unit")
        public var unit: Amazon.`Selling Partner`.MerchantFulfillment.LabelDimensions.Unit

        public init(length: Double, width: Double, unit: Amazon.`Selling Partner`.MerchantFulfillment.LabelDimensions.Unit) {
            self.length = length
            self.width = width
            self.unit = unit
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.LabelDimensions.Unit {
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

extension Amazon.`Selling Partner`.MerchantFulfillment.LabelDimensions {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inches
        case centimeters
        case other(String)
    }
}
