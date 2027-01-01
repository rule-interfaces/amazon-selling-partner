import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalWeight: Hashable, Sendable, JSON.Coded {
        @Named("unitOfMeasure")
        public var unitOfMeasure: Amazon.`Selling Partner`.VendorShipments.TotalWeight.UnitOfMeasure
        public var amount: String

        public init(unitOfMeasure: Amazon.`Selling Partner`.VendorShipments.TotalWeight.UnitOfMeasure, amount: String) {
            self.unitOfMeasure = unitOfMeasure
            self.amount = amount
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.TotalWeight.UnitOfMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POUNDS": .pounds
            case "OUNCES": .ounces
            case "GRAMS": .grams
            case "KILOGRAMS": .kilograms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pounds: "POUNDS"
        case .ounces: "OUNCES"
        case .grams: "GRAMS"
        case .kilograms: "KILOGRAMS"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.TotalWeight {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pounds
        case ounces
        case grams
        case kilograms
        case other(String)
    }
}
