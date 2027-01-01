import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Volume: Hashable, Sendable, JSON.Coded {
        @Named("unitOfMeasure")
        public var unitOfMeasure: Amazon.`Selling Partner`.VendorShipments.Volume.UnitOfMeasure
        public var value: String

        public init(unitOfMeasure: Amazon.`Selling Partner`.VendorShipments.Volume.UnitOfMeasure, value: String) {
            self.unitOfMeasure = unitOfMeasure
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Volume.UnitOfMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CuFt": .cuFt
            case "CuIn": .cuIn
            case "CuM": .cuM
            case "CuY": .cuY
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cuFt: "CuFt"
        case .cuIn: "CuIn"
        case .cuM: "CuM"
        case .cuY: "CuY"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Volume {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cuFt
        case cuIn
        case cuM
        case cuY
        case other(String)
    }
}
