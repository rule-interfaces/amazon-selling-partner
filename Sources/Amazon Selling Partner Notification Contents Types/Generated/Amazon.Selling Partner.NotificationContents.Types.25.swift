import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxInvoiceIssuanceEligibilityStatusChange: Hashable, Sendable, JSON.Coded {
        @Named("notificationVersion")
        public var notificationVersion: String
        @Named("notificationType")
        public let notificationType: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChange.NotificationType
        @Named("payloadVersion")
        public var payloadVersion: String
        @Named("eventTime")
        public var eventTime: String
        @Named("notificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangeNotificationMetadata
        public var payload: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload

        public init(
            notificationVersion: String,
            payloadVersion: String,
            eventTime: String,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangeNotificationMetadata,
            payload: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload
        ) {
            self.notificationVersion = notificationVersion
            self.payloadVersion = payloadVersion
            self.eventTime = eventTime
            self.notificationMetadata = notificationMetadata
            self.payload = payload
            self.notificationType = .taxInvoiceIssuanceEligibilityStatusChange
        }

        private init(
            notificationVersion: String,
            notificationType: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChange.NotificationType,
            payloadVersion: String,
            eventTime: String,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangeNotificationMetadata,
            payload: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload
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

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChange.NotificationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChange {
    public enum NotificationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxInvoiceIssuanceEligibilityStatusChange = "TAX_INVOICE_ISSUANCE_ELIGIBILITY_STATUS_CHANGE"
    }
}
