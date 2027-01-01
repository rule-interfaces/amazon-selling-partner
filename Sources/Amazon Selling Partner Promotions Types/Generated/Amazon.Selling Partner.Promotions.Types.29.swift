public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpfrontFee: Hashable, Sendable, JSON.Coded {
        public var rate: Amazon.`Selling Partner`.Promotions.Currency
        public var frequency: Amazon.`Selling Partner`.Promotions.UpfrontFee.Frequency

        public init(rate: Amazon.`Selling Partner`.Promotions.Currency, frequency: Amazon.`Selling Partner`.Promotions.UpfrontFee.Frequency) {
            self.rate = rate
            self.frequency = frequency
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.UpfrontFee.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE_TIME": .oneTime
            case "DAILY": .daily
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneTime: "ONE_TIME"
        case .daily: "DAILY"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.UpfrontFee {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneTime
        case daily
        case other(String)
    }
}
