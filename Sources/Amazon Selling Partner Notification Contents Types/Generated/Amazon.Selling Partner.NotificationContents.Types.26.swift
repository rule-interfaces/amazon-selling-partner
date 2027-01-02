import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxInvoiceIssuanceStatus: Hashable, Sendable, JSON.Coded {
        @Named("notificationVersion")
        public var notificationVersion: String
        @Named("notificationType")
        public let notificationType: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatus.NotificationType
        @Named("payloadVersion")
        public var payloadVersion: String
        @Named("eventTime")
        public var eventTime: String
        @Named("notificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatusNotificationMetadata
        public var payload: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatusPayload

        public init(
            notificationVersion: String,
            payloadVersion: String,
            eventTime: String,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatusNotificationMetadata,
            payload: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatusPayload
        ) {
            self.notificationVersion = notificationVersion
            self.payloadVersion = payloadVersion
            self.eventTime = eventTime
            self.notificationMetadata = notificationMetadata
            self.payload = payload
            self.notificationType = .taxInvoiceIssuanceStatus
        }

        private init(
            notificationVersion: String,
            notificationType: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatus.NotificationType,
            payloadVersion: String,
            eventTime: String,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatusNotificationMetadata,
            payload: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatusPayload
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

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatus.NotificationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatus {
    public enum NotificationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxInvoiceIssuanceStatus = "TAX_INVOICE_ISSUANCE_STATUS"
    }
}
