import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHealth: Hashable, Sendable, JSON.Coded {
        @Named("accountStatuses")
        public var accountStatuses: [Amazon.`Selling Partner`.ReportContents.AccountHealth.AccountStatuses]
        @Named("performanceMetrics")
        public var performanceMetrics: [Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics]

        public init(
            accountStatuses: [Amazon.`Selling Partner`.ReportContents.AccountHealth.AccountStatuses],
            performanceMetrics: [Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics]
        ) {
            self.accountStatuses = accountStatuses
            self.performanceMetrics = performanceMetrics
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.AccountStatuses.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NORMAL": .normal
            case "AT_RISK": .atRisk
            case "DEACTIVATED": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "NORMAL"
        case .atRisk: "AT_RISK"
        case .deactivated: "DEACTIVATED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.AccountStatuses {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case atRisk
        case deactivated
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.InvoiceDefect.Status {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.InvoiceDefect {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.MissingInvoice.Status {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.MissingInvoice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.LateInvoice.Status {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.LateInvoice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.Status {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.TargetCondition {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceDefect: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.InvoiceDefect.Status

        public init(count: Int64, status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.InvoiceDefect.Status) {
            self.count = count
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MissingInvoice: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.MissingInvoice.Status

        public init(count: Int64, status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.MissingInvoice.Status) {
            self.count = count
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LateInvoice: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.LateInvoice.Status

        public init(count: Int64, status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.LateInvoice.Status) {
            self.count = count
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate {
    public enum TargetCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greaterThan
        case lessThan
        case equals
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.LateShipmentRate.Status {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.LateShipmentRate.TargetCondition {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.LateShipmentRate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.LateShipmentRate {
    public enum TargetCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greaterThan
        case lessThan
        case equals
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.OnTimeDeliveryRate.Status {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.OnTimeDeliveryRate.TargetCondition {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.OnTimeDeliveryRate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.OnTimeDeliveryRate {
    public enum TargetCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greaterThan
        case lessThan
        case equals
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.UnitOnTimeDeliveryRate.Status {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.UnitOnTimeDeliveryRate.TargetCondition {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.UnitOnTimeDeliveryRate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.UnitOnTimeDeliveryRate {
    public enum TargetCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greaterThan
        case lessThan
        case equals
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.ValidTrackingRate.Status {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.ValidTrackingRate.TargetCondition {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.ValidTrackingRate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.ValidTrackingRate {
    public enum TargetCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greaterThan
        case lessThan
        case equals
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.PreFulfillmentCancellationRate.Status {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.PreFulfillmentCancellationRate.TargetCondition {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.PreFulfillmentCancellationRate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.PreFulfillmentCancellationRate {
    public enum TargetCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greaterThan
        case lessThan
        case equals
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.WarningStates.Status {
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

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.WarningStates {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case bad
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.AccountHealthRating.AccountHealthRatingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GREAT": .great
            case "WARNED": .warned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .great: "GREAT"
        case .warned: "WARNED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.AccountHealthRating {
    public enum AccountHealthRatingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case great
        case warned
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceDefectRate: Hashable, Sendable, JSON.Coded {
        @Named("reportingDateRange")
        public var reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange
        @Named("orderCount")
        public var orderCount: Int64
        @Named("invoiceDefect")
        public var invoiceDefect: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.InvoiceDefect
        @Named("missingInvoice")
        public var missingInvoice: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.MissingInvoice
        @Named("lateInvoice")
        public var lateInvoice: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.LateInvoice
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.Status
        public var rate: JSON.Decimal
        @Named("targetValue")
        public var targetValue: JSON.Decimal
        @Named("targetCondition")
        public var targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.TargetCondition

        public init(
            reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange,
            orderCount: Int64,
            invoiceDefect: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.InvoiceDefect,
            missingInvoice: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.MissingInvoice,
            lateInvoice: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.LateInvoice,
            status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.Status,
            rate: JSON.Decimal,
            targetValue: JSON.Decimal,
            targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate.TargetCondition
        ) {
            self.reportingDateRange = reportingDateRange
            self.orderCount = orderCount
            self.invoiceDefect = invoiceDefect
            self.missingInvoice = missingInvoice
            self.lateInvoice = lateInvoice
            self.status = status
            self.rate = rate
            self.targetValue = targetValue
            self.targetCondition = targetCondition
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LateShipmentRate: Hashable, Sendable, JSON.Coded {
        @Named("reportingDateRange")
        public var reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange
        @Named("orderCount")
        public var orderCount: Int64
        @Named("lateShipmentCount")
        public var lateShipmentCount: Int64
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.LateShipmentRate.Status
        public var rate: JSON.Decimal
        @Named("targetValue")
        public var targetValue: JSON.Decimal
        @Named("targetCondition")
        public var targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.LateShipmentRate.TargetCondition

        public init(
            reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange,
            orderCount: Int64,
            lateShipmentCount: Int64,
            status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.LateShipmentRate.Status,
            rate: JSON.Decimal,
            targetValue: JSON.Decimal,
            targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.LateShipmentRate.TargetCondition
        ) {
            self.reportingDateRange = reportingDateRange
            self.orderCount = orderCount
            self.lateShipmentCount = lateShipmentCount
            self.status = status
            self.rate = rate
            self.targetValue = targetValue
            self.targetCondition = targetCondition
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderDefectRate: Hashable, Sendable, JSON.Coded {
        public var mfn: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate
        public var afn: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate

        public init(mfn: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate, afn: Amazon.`Selling Partner`.ReportContents.AccountHealthOrderDefectRate) {
            self.mfn = mfn
            self.afn = afn
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnTimeDeliveryRate: Hashable, Sendable, JSON.Coded {
        @Named("reportingDateRange")
        public var reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange
        @Named("shipmentCountWithValidTracking")
        public var shipmentCountWithValidTracking: JSON.Decimal
        @Named("onTimeDeliveryCount")
        public var onTimeDeliveryCount: Int64
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.OnTimeDeliveryRate.Status
        public var rate: JSON.Decimal
        @Named("targetValue")
        public var targetValue: JSON.Decimal
        @Named("targetCondition")
        public var targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.OnTimeDeliveryRate.TargetCondition

        public init(
            reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange,
            shipmentCountWithValidTracking: JSON.Decimal,
            onTimeDeliveryCount: Int64,
            status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.OnTimeDeliveryRate.Status,
            rate: JSON.Decimal,
            targetValue: JSON.Decimal,
            targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.OnTimeDeliveryRate.TargetCondition
        ) {
            self.reportingDateRange = reportingDateRange
            self.shipmentCountWithValidTracking = shipmentCountWithValidTracking
            self.onTimeDeliveryCount = onTimeDeliveryCount
            self.status = status
            self.rate = rate
            self.targetValue = targetValue
            self.targetCondition = targetCondition
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitOnTimeDeliveryRate: Hashable, Sendable, JSON.Coded {
        @Named("reportingDateRange")
        public var reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.UnitOnTimeDeliveryRate.Status
        @Named("targetValue")
        public var targetValue: JSON.Decimal
        @Named("targetCondition")
        public var targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.UnitOnTimeDeliveryRate.TargetCondition
        @Named("unitOnTimeDeliveryCount")
        public var unitOnTimeDeliveryCount: Int64
        @Named("totalUnitCount")
        public var totalUnitCount: Int64
        public var rate: JSON.Decimal

        public init(
            reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange,
            status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.UnitOnTimeDeliveryRate.Status,
            targetValue: JSON.Decimal,
            targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.UnitOnTimeDeliveryRate.TargetCondition,
            unitOnTimeDeliveryCount: Int64,
            totalUnitCount: Int64,
            rate: JSON.Decimal
        ) {
            self.reportingDateRange = reportingDateRange
            self.status = status
            self.targetValue = targetValue
            self.targetCondition = targetCondition
            self.unitOnTimeDeliveryCount = unitOnTimeDeliveryCount
            self.totalUnitCount = totalUnitCount
            self.rate = rate
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidTrackingRate: Hashable, Sendable, JSON.Coded {
        @Named("reportingDateRange")
        public var reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange
        @Named("shipmentCount")
        public var shipmentCount: Int64
        @Named("validTrackingCount")
        public var validTrackingCount: Int64
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.ValidTrackingRate.Status
        public var rate: JSON.Decimal
        @Named("targetValue")
        public var targetValue: JSON.Decimal
        @Named("targetCondition")
        public var targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.ValidTrackingRate.TargetCondition

        public init(
            reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange,
            shipmentCount: Int64,
            validTrackingCount: Int64,
            status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.ValidTrackingRate.Status,
            rate: JSON.Decimal,
            targetValue: JSON.Decimal,
            targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.ValidTrackingRate.TargetCondition
        ) {
            self.reportingDateRange = reportingDateRange
            self.shipmentCount = shipmentCount
            self.validTrackingCount = validTrackingCount
            self.status = status
            self.rate = rate
            self.targetValue = targetValue
            self.targetCondition = targetCondition
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreFulfillmentCancellationRate: Hashable, Sendable, JSON.Coded {
        @Named("reportingDateRange")
        public var reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange
        @Named("orderCount")
        public var orderCount: Int64
        @Named("cancellationCount")
        public var cancellationCount: Int64
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.PreFulfillmentCancellationRate.Status
        public var rate: JSON.Decimal
        @Named("targetValue")
        public var targetValue: JSON.Decimal
        @Named("targetCondition")
        public var targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.PreFulfillmentCancellationRate.TargetCondition

        public init(
            reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange,
            orderCount: Int64,
            cancellationCount: Int64,
            status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.PreFulfillmentCancellationRate.Status,
            rate: JSON.Decimal,
            targetValue: JSON.Decimal,
            targetCondition: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.PreFulfillmentCancellationRate.TargetCondition
        ) {
            self.reportingDateRange = reportingDateRange
            self.orderCount = orderCount
            self.cancellationCount = cancellationCount
            self.status = status
            self.rate = rate
            self.targetValue = targetValue
            self.targetCondition = targetCondition
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarningStates: Hashable, Sendable, JSON.Coded {
        @Named("warningType")
        public var warningType: String
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.WarningStates.Status

        public init(warningType: String, status: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.WarningStates.Status) {
            self.warningType = warningType
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHealthRating: Hashable, Sendable, JSON.Coded {
        @Named("reportingDateRange")
        public var reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange
        @Named("accountHealthRatingStatus")
        public var accountHealthRatingStatus: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.AccountHealthRating.AccountHealthRatingStatus?

        public init(
            reportingDateRange: Amazon.`Selling Partner`.ReportContents.AccountHealthReportingDateRange,
            accountHealthRatingStatus: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.AccountHealthRating.AccountHealthRatingStatus? = nil
        ) {
            self.reportingDateRange = reportingDateRange
            self.accountHealthRatingStatus = accountHealthRatingStatus
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountStatuses: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var status: Amazon.`Selling Partner`.ReportContents.AccountHealth.AccountStatuses.Status

        public init(marketplaceId: String, status: Amazon.`Selling Partner`.ReportContents.AccountHealth.AccountStatuses.Status) {
            self.marketplaceId = marketplaceId
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.AccountHealth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformanceMetrics: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("invoiceDefectRate")
        public var invoiceDefectRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate
        @Named("lateShipmentRate")
        public var lateShipmentRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.LateShipmentRate
        @Named("orderDefectRate")
        public var orderDefectRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.OrderDefectRate
        @Named("onTimeDeliveryRate")
        public var onTimeDeliveryRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.OnTimeDeliveryRate
        @Named("unitOnTimeDeliveryRate")
        public var unitOnTimeDeliveryRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.UnitOnTimeDeliveryRate
        @Named("validTrackingRate")
        public var validTrackingRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.ValidTrackingRate
        @Named("accountHealthRating")
        public var accountHealthRating: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.AccountHealthRating
        @Named("listingPolicyViolations")
        public var listingPolicyViolations: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation
        @Named("productAuthenticityCustomerComplaints")
        public var productAuthenticityCustomerComplaints: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation
        @Named("productConditionCustomerComplaints")
        public var productConditionCustomerComplaints: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation
        @Named("productSafetyCustomerComplaints")
        public var productSafetyCustomerComplaints: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation
        @Named("receivedIntellectualPropertyComplaints")
        public var receivedIntellectualPropertyComplaints: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation
        @Named("foodAndProductSafetyIssues")
        public var foodAndProductSafetyIssues: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation
        @Named("otherPolicyViolations")
        public var otherPolicyViolations: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation
        @Named("preFulfillmentCancellationRate")
        public var preFulfillmentCancellationRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.PreFulfillmentCancellationRate?
        @Named("warningStates")
        public var warningStates: [Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.WarningStates]?
        @Named("restrictedProductPolicyViolations")
        public var restrictedProductPolicyViolations: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation?
        @Named("suspectedIntellectualPropertyViolations")
        public var suspectedIntellectualPropertyViolations: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation?
        @Named("documentRequests")
        public var documentRequests: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation?

        @inline(never)
        public init(
            marketplaceId: String,
            invoiceDefectRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.InvoiceDefectRate,
            lateShipmentRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.LateShipmentRate,
            orderDefectRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.OrderDefectRate,
            onTimeDeliveryRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.OnTimeDeliveryRate,
            unitOnTimeDeliveryRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.UnitOnTimeDeliveryRate,
            validTrackingRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.ValidTrackingRate,
            accountHealthRating: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.AccountHealthRating,
            listingPolicyViolations: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation,
            productAuthenticityCustomerComplaints: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation,
            productConditionCustomerComplaints: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation,
            productSafetyCustomerComplaints: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation,
            receivedIntellectualPropertyComplaints: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation,
            foodAndProductSafetyIssues: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation,
            otherPolicyViolations: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation,
            preFulfillmentCancellationRate: Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.PreFulfillmentCancellationRate? = nil,
            warningStates: [Amazon.`Selling Partner`.ReportContents.AccountHealth.PerformanceMetrics.WarningStates]? = nil,
            restrictedProductPolicyViolations: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation? = nil,
            suspectedIntellectualPropertyViolations: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation? = nil,
            documentRequests: Amazon.`Selling Partner`.ReportContents.AccountHealthListingLevelViolation? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.invoiceDefectRate = invoiceDefectRate
            self.lateShipmentRate = lateShipmentRate
            self.orderDefectRate = orderDefectRate
            self.onTimeDeliveryRate = onTimeDeliveryRate
            self.unitOnTimeDeliveryRate = unitOnTimeDeliveryRate
            self.validTrackingRate = validTrackingRate
            self.accountHealthRating = accountHealthRating
            self.listingPolicyViolations = listingPolicyViolations
            self.productAuthenticityCustomerComplaints = productAuthenticityCustomerComplaints
            self.productConditionCustomerComplaints = productConditionCustomerComplaints
            self.productSafetyCustomerComplaints = productSafetyCustomerComplaints
            self.receivedIntellectualPropertyComplaints = receivedIntellectualPropertyComplaints
            self.foodAndProductSafetyIssues = foodAndProductSafetyIssues
            self.otherPolicyViolations = otherPolicyViolations
            self.preFulfillmentCancellationRate = preFulfillmentCancellationRate
            self.warningStates = warningStates
            self.restrictedProductPolicyViolations = restrictedProductPolicyViolations
            self.suspectedIntellectualPropertyViolations = suspectedIntellectualPropertyViolations
            self.documentRequests = documentRequests
        }
    }
}
