import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dimensions: Hashable, Sendable, JSON.Coded {
        public var length: String
        public var width: String
        public var height: String
        @Named("unitOfMeasure")
        public var unitOfMeasure: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Dimensions.UnitOfMeasure

        public init(length: String, width: String, height: String, unitOfMeasure: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Dimensions.UnitOfMeasure) {
            self.length = length
            self.width = width
            self.height = height
            self.unitOfMeasure = unitOfMeasure
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Dimensions.UnitOfMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN": .`in`
            case "CM": .cm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`in`: "IN"
        case .cm: "CM"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Dimensions {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case cm
        case other(String)
    }
}
