import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHealthListingLevelViolation: Hashable, Sendable, JSON.Coded {
        @Named("reportingDateRange")
        public var reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange
        @Named("defectsCount")
        public var defectsCount: Int64
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation.Status
        @Named("targetValue")
        public var targetValue: JSON.Decimal
        @Named("targetCondition")
        public var targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation.TargetCondition

        public init(
            reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange,
            defectsCount: Int64,
            status: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation.Status,
            targetValue: JSON.Decimal,
            targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation.TargetCondition
        ) {
            self.reportingDateRange = reportingDateRange
            self.defectsCount = defectsCount
            self.status = status
            self.targetValue = targetValue
            self.targetCondition = targetCondition
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation.Status {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation.TargetCondition {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation {
    public enum TargetCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greaterThan
        case lessThan
        case equals
        case other(String)
    }
}
