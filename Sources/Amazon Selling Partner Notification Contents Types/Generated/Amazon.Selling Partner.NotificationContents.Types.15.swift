public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingsItemIssuesChangeV2023: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String
        @Named("NotificationType")
        public let notificationType: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.NotificationType
        @Named("PayloadVersion")
        public var payloadVersion: String
        @Named("EventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload
        @Named("NotificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.NotificationMetadata

        public init(
            notificationVersion: String,
            payloadVersion: String,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.NotificationMetadata
        ) {
            self.notificationVersion = notificationVersion
            self.payloadVersion = payloadVersion
            self.eventTime = eventTime
            self.payload = payload
            self.notificationMetadata = notificationMetadata
            self.notificationType = .listingsItemIssuesChange
        }

        private init(
            notificationVersion: String,
            notificationType: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.NotificationType,
            payloadVersion: String,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.NotificationMetadata
        ) {
            self.notificationVersion = notificationVersion
            self.notificationType = notificationType
            self.payloadVersion = payloadVersion
            self.eventTime = eventTime
            self.payload = payload
            self.notificationMetadata = notificationMetadata
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.NotificationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Severities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "ERROR": .error
            case "WARNING": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .error: "ERROR"
        case .warning: "WARNING"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ERROR": .error
            case "WARNING": .warning
            case "INFO": .info
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "ERROR"
        case .warning: "WARNING"
        case .info: "INFO"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Enforcements.Exemption.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXEMPT": .exempt
            case "EXEMPT_UNTIL_EXPIRY_DATE": .exemptUntilExpiryDate
            case "NOT_EXEMPT": .notExempt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exempt: "EXEMPT"
        case .exemptUntilExpiryDate: "EXEMPT_UNTIL_EXPIRY_DATE"
        case .notExempt: "NOT_EXEMPT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Enforcements.Exemption {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exempt
        case exemptUntilExpiryDate
        case notExempt
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Enforcements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var action: String

        public init(action: String) {
            self.action = action
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Enforcements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exemption: Hashable, Sendable, JSON.Coded {
        public var status: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Enforcements.Exemption.Status
        @Named("expiryDate")
        public var expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            status: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Enforcements.Exemption.Status,
            expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.status = status
            self.expiryDate = expiryDate
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case info
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enforcements: Hashable, Sendable, JSON.Coded {
        public var actions: [Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Enforcements.Actions]
        public var exemption: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Enforcements.Exemption

        public init(
            actions: [Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Enforcements.Actions],
            exemption: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Enforcements.Exemption
        ) {
            self.actions = actions
            self.exemption = exemption
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.IssuesCoverage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETE": .complete
            case "PARTIAL": .partial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "COMPLETE"
        case .partial: "PARTIAL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload {
    public enum Severities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case error
        case warning
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issues: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var severity: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Severity
        public var categories: [String]
        @Named("attributeNames")
        public var attributeNames: [String]?
        public var enforcements: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Enforcements?
        @Named("marketplaceIds")
        public var marketplaceIds: [String]?

        public init(
            code: String,
            message: String,
            severity: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Severity,
            categories: [String],
            attributeNames: [String]? = nil,
            enforcements: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues.Enforcements? = nil,
            marketplaceIds: [String]? = nil
        ) {
            self.code = code
            self.message = message
            self.severity = severity
            self.categories = categories
            self.attributeNames = attributeNames
            self.enforcements = enforcements
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload {
    public enum IssuesCoverage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case partial
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023 {
    public enum NotificationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listingsItemIssuesChange = "LISTINGS_ITEM_ISSUES_CHANGE"
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("SellerId")
        public var sellerId: String
        @Named("Sku")
        public var sku: String
        @Named("Severities")
        public var severities: [Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Severities]
        @Named("Issues")
        public var issues: [Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues]
        @Named("Locale")
        public var locale: String
        @Named("IssuesCoverage")
        public var issuesCoverage: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.IssuesCoverage
        @Named("TotalIssueCount")
        public var totalIssueCount: Int64
        @Named("IncludedIssueCount")
        public var includedIssueCount: Int64
        @Named("MarketplaceId")
        public var marketplaceId: String?
        @Named("Asin")
        public var asin: String?
        @Named("EnforcementActions")
        public var enforcementActions: [String]?

        public init(
            sellerId: String,
            sku: String,
            severities: [Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Severities],
            issues: [Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.Issues],
            locale: String,
            issuesCoverage: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.Payload.IssuesCoverage,
            totalIssueCount: Int64,
            includedIssueCount: Int64,
            marketplaceId: String? = nil,
            asin: String? = nil,
            enforcementActions: [String]? = nil
        ) {
            self.sellerId = sellerId
            self.sku = sku
            self.severities = severities
            self.issues = issues
            self.locale = locale
            self.issuesCoverage = issuesCoverage
            self.totalIssueCount = totalIssueCount
            self.includedIssueCount = includedIssueCount
            self.marketplaceId = marketplaceId
            self.asin = asin
            self.enforcementActions = enforcementActions
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationMetadata: Hashable, Sendable, JSON.Coded {
        @Named("ApplicationId")
        public var applicationId: String
        @Named("SubscriptionId")
        public var subscriptionId: String
        @Named("PublishTime")
        public var publishTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("NotificationId")
        public var notificationId: String

        public init(applicationId: String, subscriptionId: String, publishTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, notificationId: String) {
            self.applicationId = applicationId
            self.subscriptionId = subscriptionId
            self.publishTime = publishTime
            self.notificationId = notificationId
        }
    }
}
