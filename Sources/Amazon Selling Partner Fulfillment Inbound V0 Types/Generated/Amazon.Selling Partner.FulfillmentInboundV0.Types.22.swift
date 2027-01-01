import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        @Named("CurrencyCode")
        public var currencyCode: Amazon.`Selling Partner`.FulfillmentInboundV0.Amount.CurrencyCode
        @Named("Value")
        public var value: JSON.Decimal

        public init(currencyCode: Amazon.`Selling Partner`.FulfillmentInboundV0.Amount.CurrencyCode, value: JSON.Decimal) {
            self.currencyCode = currencyCode
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Amount.CurrencyCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USD": .usd
            case "GBP": .gbp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usd: "USD"
        case .gbp: "GBP"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Amount {
    public enum CurrencyCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usd
        case gbp
        case other(String)
    }
}
