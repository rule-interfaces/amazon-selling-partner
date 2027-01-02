import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHealthOrderDefectRate: Hashable, Sendable, JSON.Coded {
        @Named("reportingDateRange")
        public var reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange
        @Named("orderCount")
        public var orderCount: Int64
        @Named("orderWithDefects")
        public var orderWithDefects: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.OrderWithDefects
        public var claims: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Claims
        public var chargebacks: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Chargebacks
        @Named("negativeFeedback")
        public var negativeFeedback: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.NegativeFeedback
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Status
        public var rate: JSON.Decimal
        @Named("targetValue")
        public var targetValue: JSON.Decimal
        @Named("targetCondition")
        public var targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.TargetCondition

        public init(
            reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange,
            orderCount: Int64,
            orderWithDefects: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.OrderWithDefects,
            claims: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Claims,
            chargebacks: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Chargebacks,
            negativeFeedback: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.NegativeFeedback,
            status: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Status,
            rate: JSON.Decimal,
            targetValue: JSON.Decimal,
            targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.TargetCondition
        ) {
            self.reportingDateRange = reportingDateRange
            self.orderCount = orderCount
            self.orderWithDefects = orderWithDefects
            self.claims = claims
            self.chargebacks = chargebacks
            self.negativeFeedback = negativeFeedback
            self.status = status
            self.rate = rate
            self.targetValue = targetValue
            self.targetCondition = targetCondition
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.OrderWithDefects.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOOD": .good
            case "BAD": .bad
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .good: "GOOD"
        case .bad: "BAD"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.OrderWithDefects {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Claims.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOOD": .good
            case "BAD": .bad
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .good: "GOOD"
        case .bad: "BAD"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Claims {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Chargebacks.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOOD": .good
            case "BAD": .bad
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .good: "GOOD"
        case .bad: "BAD"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Chargebacks {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.NegativeFeedback.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOOD": .good
            case "BAD": .bad
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .good: "GOOD"
        case .bad: "BAD"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.NegativeFeedback {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOOD": .good
            case "BAD": .bad
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .good: "GOOD"
        case .bad: "BAD"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.TargetCondition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GREATER_THAN": .greaterThan
            case "LESS_THAN": .lessThan
            case "EQUALS": .equals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .greaterThan: "GREATER_THAN"
        case .lessThan: "LESS_THAN"
        case .equals: "EQUALS"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderWithDefects: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.OrderWithDefects.Status

        public init(count: Int64, status: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.OrderWithDefects.Status) {
            self.count = count
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Claims: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Claims.Status

        public init(count: Int64, status: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Claims.Status) {
            self.count = count
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chargebacks: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Chargebacks.Status

        public init(count: Int64, status: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.Chargebacks.Status) {
            self.count = count
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeFeedback: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.NegativeFeedback.Status

        public init(count: Int64, status: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate.NegativeFeedback.Status) {
            self.count = count
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate {
    public enum TargetCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greaterThan
        case lessThan
        case equals
        case other(String)
    }
}
