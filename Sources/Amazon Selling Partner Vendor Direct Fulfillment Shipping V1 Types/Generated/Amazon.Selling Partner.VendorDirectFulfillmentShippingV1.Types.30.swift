import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weight: Hashable, Sendable, JSON.Coded {
        @Named("unitOfMeasure")
        public var unitOfMeasure: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Weight.UnitOfMeasure
        public var value: String

        public init(unitOfMeasure: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Weight.UnitOfMeasure, value: String) {
            self.unitOfMeasure = unitOfMeasure
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Weight.UnitOfMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KG": .kg
            case "LB": .lb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kg: "KG"
        case .lb: "LB"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Weight {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kg
        case lb
        case other(String)
    }
}
