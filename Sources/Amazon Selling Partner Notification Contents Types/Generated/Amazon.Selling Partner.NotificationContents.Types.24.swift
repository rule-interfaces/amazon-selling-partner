import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxInvoiceExportStatusChange: Hashable, Sendable, JSON.Coded {
        @Named("notificationVersion")
        public var notificationVersion: String
        @Named("notificationType")
        public let notificationType: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChange.NotificationType
        @Named("payloadVersion")
        public var payloadVersion: String
        @Named("eventTime")
        public var eventTime: String
        @Named("notificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChangeNotificationMetadata
        public var payload: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChangePayload

        public init(
            notificationVersion: String,
            payloadVersion: String,
            eventTime: String,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChangeNotificationMetadata,
            payload: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChangePayload
        ) {
            self.notificationVersion = notificationVersion
            self.payloadVersion = payloadVersion
            self.eventTime = eventTime
            self.notificationMetadata = notificationMetadata
            self.payload = payload
            self.notificationType = .taxInvoiceExportStatusChange
        }

        private init(
            notificationVersion: String,
            notificationType: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChange.NotificationType,
            payloadVersion: String,
            eventTime: String,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChangeNotificationMetadata,
            payload: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChangePayload
        ) {
            self.notificationVersion = notificationVersion
            self.notificationType = notificationType
            self.payloadVersion = payloadVersion
            self.eventTime = eventTime
            self.notificationMetadata = notificationMetadata
            self.payload = payload
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChange.NotificationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChange {
    public enum NotificationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxInvoiceExportStatusChange = "TAX_INVOICE_EXPORT_STATUS_CHANGE"
    }
}
