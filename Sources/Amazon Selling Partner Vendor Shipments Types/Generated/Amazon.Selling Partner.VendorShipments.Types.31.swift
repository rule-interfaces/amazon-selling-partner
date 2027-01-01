import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dimensions: Hashable, Sendable, JSON.Coded {
        public var length: String
        public var width: String
        public var height: String
        @Named("unitOfMeasure")
        public var unitOfMeasure: Amazon.`Selling Partner`.VendorShipments.Dimensions.UnitOfMeasure

        public init(length: String, width: String, height: String, unitOfMeasure: Amazon.`Selling Partner`.VendorShipments.Dimensions.UnitOfMeasure) {
            self.length = length
            self.width = width
            self.height = height
            self.unitOfMeasure = unitOfMeasure
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Dimensions.UnitOfMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "In": .`in`
            case "Ft": .ft
            case "Meter": .meter
            case "Yard": .yard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`in`: "In"
        case .ft: "Ft"
        case .meter: "Meter"
        case .yard: "Yard"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Dimensions {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case ft
        case meter
        case yard
        case other(String)
    }
}
