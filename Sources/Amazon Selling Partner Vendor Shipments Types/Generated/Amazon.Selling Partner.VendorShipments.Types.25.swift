import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weight: Hashable, Sendable, JSON.Coded {
        @Named("unitOfMeasure")
        public var unitOfMeasure: Amazon.`Selling Partner`.VendorShipments.Weight.UnitOfMeasure
        public var value: String

        public init(unitOfMeasure: Amazon.`Selling Partner`.VendorShipments.Weight.UnitOfMeasure, value: String) {
            self.unitOfMeasure = unitOfMeasure
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Weight.UnitOfMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "G": .g
            case "Kg": .kg
            case "Oz": .oz
            case "Lb": .lb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .g: "G"
        case .kg: "Kg"
        case .oz: "Oz"
        case .lb: "Lb"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Weight {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case g
        case kg
        case oz
        case lb
        case other(String)
    }
}
