import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.Promotions.Budget.TypeValue
        public var value: JSON.Decimal
        @Named("currencyCode")
        public var currencyCode: String?

        public init(type: Amazon.`Selling Partner`.Promotions.Budget.TypeValue, value: JSON.Decimal, currencyCode: String? = nil) {
            self.type = type
            self.value = value
            self.currencyCode = currencyCode
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.Budget.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMOUNT": .amount
            case "UNITS": .units
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amount: "AMOUNT"
        case .units: "UNITS"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.Budget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amount
        case units
        case other(String)
    }
}
