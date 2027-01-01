import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThroughputCap: Hashable, Sendable, JSON.Coded {
        public var value: Int64?
        @Named("timeUnit")
        public var timeUnit: Amazon.`Selling Partner`.SupplySources.ThroughputCap.TimeUnit?

        public init(value: Int64? = nil, timeUnit: Amazon.`Selling Partner`.SupplySources.ThroughputCap.TimeUnit? = nil) {
            self.value = value
            self.timeUnit = timeUnit
        }
    }
}

extension Amazon.`Selling Partner`.SupplySources.ThroughputCap.TimeUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Hours": .hours
            case "Minutes": .minutes
            case "Days": .days
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hours: "Hours"
        case .minutes: "Minutes"
        case .days: "Days"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.SupplySources.ThroughputCap {
    public enum TimeUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hours
        case minutes
        case days
        case other(String)
    }
}
