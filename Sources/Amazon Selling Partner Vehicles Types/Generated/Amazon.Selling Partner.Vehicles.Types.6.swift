public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Vehicles {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VehicleIdentifiers: Hashable, Sendable, JSON.Coded {
        public var standard: Amazon.`Selling Partner`.Vehicles.VehicleIdentifiers.Standard
        public var value: String

        public init(standard: Amazon.`Selling Partner`.Vehicles.VehicleIdentifiers.Standard, value: String) {
            self.standard = standard
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.Vehicles.VehicleIdentifiers.Standard {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KTYPE": .ktype
            case "AMAZON_ID": .amazonId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ktype: "KTYPE"
        case .amazonId: "AMAZON_ID"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Vehicles.VehicleIdentifiers {
    public enum Standard: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ktype
        case amazonId
        case other(String)
    }
}
