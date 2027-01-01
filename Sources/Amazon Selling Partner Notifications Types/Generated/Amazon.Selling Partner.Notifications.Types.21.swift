import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationSettings: Hashable, Sendable, JSON.Coded {
        @Named("aggregationTimePeriod")
        public var aggregationTimePeriod: Amazon.`Selling Partner`.Notifications.AggregationSettings.AggregationTimePeriod

        public init(aggregationTimePeriod: Amazon.`Selling Partner`.Notifications.AggregationSettings.AggregationTimePeriod) {
            self.aggregationTimePeriod = aggregationTimePeriod
        }
    }
}

extension Amazon.`Selling Partner`.Notifications.AggregationSettings.AggregationTimePeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FiveMinutes": .fiveMinutes
            case "TenMinutes": .tenMinutes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fiveMinutes: "FiveMinutes"
        case .tenMinutes: "TenMinutes"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Notifications.AggregationSettings {
    public enum AggregationTimePeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fiveMinutes
        case tenMinutes
        case other(String)
    }
}
