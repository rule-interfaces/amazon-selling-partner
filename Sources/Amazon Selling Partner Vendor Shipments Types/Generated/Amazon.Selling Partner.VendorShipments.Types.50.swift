import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duration: Hashable, Sendable, JSON.Coded {
        @Named("durationUnit")
        public var durationUnit: Amazon.`Selling Partner`.VendorShipments.Duration.DurationUnit
        @Named("durationValue")
        public var durationValue: Int64

        public init(durationUnit: Amazon.`Selling Partner`.VendorShipments.Duration.DurationUnit, durationValue: Int64) {
            self.durationUnit = durationUnit
            self.durationValue = durationValue
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Duration.DurationUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Days": .days
            case "Months": .months
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .days: "Days"
        case .months: "Months"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Duration {
    public enum DurationUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case days
        case months
        case other(String)
    }
}
