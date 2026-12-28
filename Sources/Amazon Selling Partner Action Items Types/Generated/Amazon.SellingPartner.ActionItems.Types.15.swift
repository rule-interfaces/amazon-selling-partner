import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Estimate: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.SellingPartner.ActionItems.Estimate.TypeValue
        public var value: Double?
        public var minimum: Double?
        public var maximum: Double?
        @Named("currencyCode")
        public var currencyCode: String?
        public var definition: Amazon.SellingPartner.ActionItems.EstimateDefinitionRef?

        public init(
            type: Amazon.SellingPartner.ActionItems.Estimate.TypeValue,
            value: Double? = nil,
            minimum: Double? = nil,
            maximum: Double? = nil,
            currencyCode: String? = nil,
            definition: Amazon.SellingPartner.ActionItems.EstimateDefinitionRef? = nil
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

extension Amazon.SellingPartner.ActionItems.Estimate.TypeValue {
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

extension Amazon.SellingPartner.ActionItems.Estimate {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case money
        case percent
        case count
        case other(String)
    }
}
