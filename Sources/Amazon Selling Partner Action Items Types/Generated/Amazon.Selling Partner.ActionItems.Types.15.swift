import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Estimate: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.ActionItems.Estimate.TypeValue
        public var value: Double?
        public var minimum: Double?
        public var maximum: Double?
        @Named("currencyCode")
        public var currencyCode: String?
        public var definition: Amazon.`Selling Partner`.ActionItems.EstimateDefinitionRef?

        public init(
            type: Amazon.`Selling Partner`.ActionItems.Estimate.TypeValue,
            value: Double? = nil,
            minimum: Double? = nil,
            maximum: Double? = nil,
            currencyCode: String? = nil,
            definition: Amazon.`Selling Partner`.ActionItems.EstimateDefinitionRef? = nil
        ) {
            self.type = type
            self.value = value
            self.minimum = minimum
            self.maximum = maximum
            self.currencyCode = currencyCode
            self.definition = definition
        }
    }
}

extension Amazon.`Selling Partner`.ActionItems.Estimate.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MONEY": .money
            case "PERCENT": .percent
            case "COUNT": .count
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .money: "MONEY"
        case .percent: "PERCENT"
        case .count: "COUNT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ActionItems.Estimate {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case money
        case percent
        case count
        case other(String)
    }
}
