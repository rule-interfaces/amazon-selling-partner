import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiquidVolume: Hashable, Sendable, JSON.Coded {
        @Named("Unit")
        public var unit: Amazon.`Selling Partner`.MerchantFulfillment.LiquidVolume.Unit
        @Named("Value")
        public var value: Double

        public init(unit: Amazon.`Selling Partner`.MerchantFulfillment.LiquidVolume.Unit, value: Double) {
            self.unit = unit
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.LiquidVolume.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ML": .ml
            case "L": .l
            case "FL_OZ": .flOz
            case "GAL": .gal
            case "PT": .pt
            case "QT": .qt
            case "C": .c
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ml: "ML"
        case .l: "L"
        case .flOz: "FL_OZ"
        case .gal: "GAL"
        case .pt: "PT"
        case .qt: "QT"
        case .c: "C"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.LiquidVolume {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ml
        case l
        case flOz
        case gal
        case pt
        case qt
        case c
        case other(String)
    }
}
