import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discount: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.Promotions.Discount.TypeValue
        @Named("percentOff")
        public var percentOff: Double?
        @Named("amountOff")
        public var amountOff: JSON.Decimal?
        @Named("currencyCode")
        public var currencyCode: String?

        public init(type: Amazon.`Selling Partner`.Promotions.Discount.TypeValue, percentOff: Double? = nil, amountOff: JSON.Decimal? = nil, currencyCode: String? = nil) {
            self.type = type
            self.percentOff = percentOff
            self.amountOff = amountOff
            self.currencyCode = currencyCode
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.Discount.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERCENTAGE_OFF": .percentageOff
            case "AMOUNT_OFF": .amountOff
            case "FREE_ITEM": .freeItem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percentageOff: "PERCENTAGE_OFF"
        case .amountOff: "AMOUNT_OFF"
        case .freeItem: "FREE_ITEM"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.Discount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percentageOff
        case amountOff
        case freeItem
        case other(String)
    }
}
