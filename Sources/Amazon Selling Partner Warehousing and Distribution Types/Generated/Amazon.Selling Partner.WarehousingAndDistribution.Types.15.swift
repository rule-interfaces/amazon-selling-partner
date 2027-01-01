import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderAttribute: Hashable, Sendable, JSON.Coded {
        @Named("orderPreference")
        public var orderPreference: String
        @Named("orderPreferenceValue")
        public var orderPreferenceValue: Amazon.`Selling Partner`.WarehousingAndDistribution.OrderAttribute.OrderPreferenceValue

        public init(orderPreference: String, orderPreferenceValue: Amazon.`Selling Partner`.WarehousingAndDistribution.OrderAttribute.OrderPreferenceValue) {
            self.orderPreference = orderPreference
            self.orderPreferenceValue = orderPreferenceValue
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.OrderAttribute.OrderPreferenceValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SET": .set
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .set: "SET"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.OrderAttribute {
    public enum OrderPreferenceValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case set
        case unset
        case other(String)
    }
}
