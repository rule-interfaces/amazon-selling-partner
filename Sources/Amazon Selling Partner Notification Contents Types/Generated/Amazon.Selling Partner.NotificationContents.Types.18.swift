public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingsItemSubmissionStatusChanged: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String
        @Named("NotificationType")
        public let notificationType: Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.NotificationType
        @Named("PayloadVersion")
        public var payloadVersion: String
        @Named("EventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.Payload
        @Named("NotificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.NotificationMetadata

        public init(
            notificationVersion: String,
            payloadVersion: String,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.NotificationMetadata
        ) {
            self.notificationVersion = notificationVersion
            self.payloadVersion = payloadVersion
            self.eventTime = eventTime
            self.payload = payload
            self.notificationMetadata = notificationMetadata
            self.notificationType = .listingsItemSubmissionStatusChanged
        }

        private init(
            notificationVersion: String,
            notificationType: Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.NotificationType,
            payloadVersion: String,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.NotificationMetadata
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

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.NotificationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.Payload.SubmissionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETE": .complete
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "COMPLETE"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.Payload {
    public enum SubmissionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case failed
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged {
    public enum NotificationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listingsItemSubmissionStatusChanged = "LISTINGS_ITEM_SUBMISSION_STATUS_CHANGED"
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("SellerId")
        public var sellerId: String
        @Named("Sku")
        public var sku: String
        @Named("SubmissionId")
        public var submissionId: String
        @Named("SubmissionStatus")
        public var submissionStatus: Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.Payload.SubmissionStatus
        @Named("MarketplaceIds")
        public var marketplaceIds: [String]?

        public init(
            sellerId: String,
            sku: String,
            submissionId: String,
            submissionStatus: Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.Payload.SubmissionStatus,
            marketplaceIds: [String]? = nil
        ) {
            self.sellerId = sellerId
            self.sku = sku
            self.submissionId = submissionId
            self.submissionStatus = submissionStatus
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged {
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
