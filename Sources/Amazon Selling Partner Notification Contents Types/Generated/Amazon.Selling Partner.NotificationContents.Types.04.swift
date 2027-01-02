import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataKioskQueryProcessingFinished: Hashable, Sendable, JSON.Coded {
        @Named("notificationVersion")
        public var notificationVersion: String
        @Named("notificationType")
        public var notificationType: String
        @Named("payloadVersion")
        public var payloadVersion: String
        @Named("eventTime")
        public var eventTime: String
        public var payload: Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished.Payload
        @Named("notificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished.NotificationMetadata

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: String,
            payload: Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished.NotificationMetadata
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

extension Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished.Payload.ProcessingStatus {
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

extension Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished.Payload {
    public enum ProcessingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case done
        case fatal
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?

        public init(nextToken: String? = nil) {
            self.nextToken = nextToken
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("queryId")
        public var queryId: String
        public var query: String
        @Named("processingStatus")
        public var processingStatus: Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished.Payload.ProcessingStatus
        @Named("dataDocumentId")
        public var dataDocumentId: String?
        @Named("errorDocumentId")
        public var errorDocumentId: String?
        public var pagination: Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished.Payload.Pagination?

        public init(
            accountId: String,
            queryId: String,
            query: String,
            processingStatus: Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished.Payload.ProcessingStatus,
            dataDocumentId: String? = nil,
            errorDocumentId: String? = nil,
            pagination: Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished.Payload.Pagination? = nil
        ) {
            self.accountId = accountId
            self.queryId = queryId
            self.query = query
            self.processingStatus = processingStatus
            self.dataDocumentId = dataDocumentId
            self.errorDocumentId = errorDocumentId
            self.pagination = pagination
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished {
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
