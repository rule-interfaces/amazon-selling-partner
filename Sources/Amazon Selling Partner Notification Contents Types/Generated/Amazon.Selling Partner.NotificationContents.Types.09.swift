import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedProcessingFinished: Hashable, Sendable, JSON.Coded {
        @Named("notificationVersion")
        public var notificationVersion: String
        @Named("notificationType")
        public var notificationType: String
        @Named("payloadVersion")
        public var payloadVersion: String
        @Named("eventTime")
        public var eventTime: String
        public var payload: Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished.Payload
        @Named("notificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished.NotificationMetadata

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: String,
            payload: Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished.NotificationMetadata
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

extension Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished.Payload.FeedProcessingFinishedNotification.ProcessingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCELLED": .cancelled
            case "DONE": .done
            case "FATAL": .fatal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancelled: "CANCELLED"
        case .done: "DONE"
        case .fatal: "FATAL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished.Payload.FeedProcessingFinishedNotification {
    public enum ProcessingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case done
        case fatal
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedProcessingFinishedNotification: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("feedId")
        public var feedId: String
        @Named("feedType")
        public var feedType: String
        @Named("processingStatus")
        public var processingStatus: Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished.Payload.FeedProcessingFinishedNotification.ProcessingStatus
        @Named("sellerId")
        public var sellerId: String?
        @Named("resultFeedDocumentId")
        public var resultFeedDocumentId: String?

        public init(
            accountId: String,
            feedId: String,
            feedType: String,
            processingStatus: Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished.Payload.FeedProcessingFinishedNotification.ProcessingStatus,
            sellerId: String? = nil,
            resultFeedDocumentId: String? = nil
        ) {
            self.accountId = accountId
            self.feedId = feedId
            self.feedType = feedType
            self.processingStatus = processingStatus
            self.sellerId = sellerId
            self.resultFeedDocumentId = resultFeedDocumentId
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("feedProcessingFinishedNotification")
        public var feedProcessingFinishedNotification: Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished.Payload.FeedProcessingFinishedNotification

        public init(feedProcessingFinishedNotification: Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished.Payload.FeedProcessingFinishedNotification) {
            self.feedProcessingFinishedNotification = feedProcessingFinishedNotification
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationMetadata: Hashable, Sendable, JSON.Coded {
        @Named("applicationId")
        public var applicationId: String
        @Named("subscriptionId")
        public var subscriptionId: String
        @Named("publishTime")
        public var publishTime: String
        @Named("notificationId")
        public var notificationId: String

        public init(applicationId: String, subscriptionId: String, publishTime: String, notificationId: String) {
            self.applicationId = applicationId
            self.subscriptionId = subscriptionId
            self.publishTime = publishTime
            self.notificationId = notificationId
        }
    }
}
