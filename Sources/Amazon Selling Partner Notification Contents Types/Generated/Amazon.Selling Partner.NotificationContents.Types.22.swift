import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportProcessingFinished: Hashable, Sendable, JSON.Coded {
        @Named("notificationVersion")
        public var notificationVersion: String
        @Named("notificationType")
        public var notificationType: String
        @Named("payloadVersion")
        public var payloadVersion: String
        @Named("eventTime")
        public var eventTime: String
        public var payload: Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished.Payload
        @Named("notificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished.NotificationMetadata

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: String,
            payload: Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished.NotificationMetadata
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

extension Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished.Payload.ReportProcessingFinishedNotification.ProcessingStatus {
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

extension Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished.Payload.ReportProcessingFinishedNotification {
    public enum ProcessingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case done
        case fatal
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportProcessingFinishedNotification: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("reportId")
        public var reportId: String
        @Named("reportType")
        public var reportType: String
        @Named("processingStatus")
        public var processingStatus: Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished.Payload.ReportProcessingFinishedNotification.ProcessingStatus
        @Named("sellerId")
        public var sellerId: String?
        @Named("reportDocumentId")
        public var reportDocumentId: String?

        public init(
            accountId: String,
            reportId: String,
            reportType: String,
            processingStatus: Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished.Payload.ReportProcessingFinishedNotification.ProcessingStatus,
            sellerId: String? = nil,
            reportDocumentId: String? = nil
        ) {
            self.accountId = accountId
            self.reportId = reportId
            self.reportType = reportType
            self.processingStatus = processingStatus
            self.sellerId = sellerId
            self.reportDocumentId = reportDocumentId
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("reportProcessingFinishedNotification")
        public var reportProcessingFinishedNotification: Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished.Payload.ReportProcessingFinishedNotification

        public init(reportProcessingFinishedNotification: Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished.Payload.ReportProcessingFinishedNotification) {
            self.reportProcessingFinishedNotification = reportProcessingFinishedNotification
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished {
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
