public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingsItemIssuesChange: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String
        @Named("NotificationType")
        public let notificationType: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.NotificationType
        @Named("PayloadVersion")
        public var payloadVersion: String
        @Named("EventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.Payload
        @Named("NotificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.NotificationMetadata

        public init(
            notificationVersion: String,
            payloadVersion: String,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.NotificationMetadata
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
            notificationType: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.NotificationType,
            payloadVersion: String,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.NotificationMetadata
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

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.NotificationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.Payload.Severities {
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

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.Payload {
    public enum Severities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case error
        case warning
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange {
    public enum NotificationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listingsItemIssuesChange = "LISTINGS_ITEM_ISSUES_CHANGE"
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("SellerId")
        public var sellerId: String
        @Named("Sku")
        public var sku: String
        @Named("Severities")
        public var severities: [Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.Payload.Severities]
        @Named("MarketplaceId")
        public var marketplaceId: String?
        @Named("Asin")
        public var asin: String?
        @Named("EnforcementActions")
        public var enforcementActions: [String]?

        public init(
            sellerId: String,
            sku: String,
            severities: [Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.Payload.Severities],
            marketplaceId: String? = nil,
            asin: String? = nil,
            enforcementActions: [String]? = nil
        ) {
            self.sellerId = sellerId
            self.sku = sku
            self.severities = severities
            self.marketplaceId = marketplaceId
            self.asin = asin
            self.enforcementActions = enforcementActions
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange {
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
