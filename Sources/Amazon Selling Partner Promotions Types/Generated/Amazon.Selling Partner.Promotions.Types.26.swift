public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuantityThreshold: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.Promotions.QuantityThreshold.TypeValue
        public var quantity: Int64

        public init(type: Amazon.`Selling Partner`.Promotions.QuantityThreshold.TypeValue, quantity: Int64) {
            self.type = type
            self.quantity = quantity
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.QuantityThreshold.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AT_LEAST": .atLeast
            case "FOR_EACH": .forEach
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atLeast: "AT_LEAST"
        case .forEach: "FOR_EACH"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.QuantityThreshold {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atLeast
        case forEach
        case other(String)
    }
}
