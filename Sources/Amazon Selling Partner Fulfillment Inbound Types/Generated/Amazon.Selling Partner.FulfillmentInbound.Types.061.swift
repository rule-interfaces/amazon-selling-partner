import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dimensions: Hashable, Sendable, JSON.Coded {
        public var height: Double
        public var length: Double
        @Named("unitOfMeasurement")
        public var unitOfMeasurement: Amazon.`Selling Partner`.FulfillmentInbound.Dimensions.UnitOfMeasurement
        public var width: Double

        public init(height: Double, length: Double, unitOfMeasurement: Amazon.`Selling Partner`.FulfillmentInbound.Dimensions.UnitOfMeasurement, width: Double) {
            self.height = height
            self.length = length
            self.unitOfMeasurement = unitOfMeasurement
            self.width = width
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Dimensions.UnitOfMeasurement {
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

extension Amazon.`Selling Partner`.FulfillmentInbound.Dimensions {
    public enum UnitOfMeasurement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case cm
        case other(String)
    }
}
