import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxInvoiceIssuanceEligibilityStatusChangeNotificationMetadata: Hashable, Sendable, JSON.Coded {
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
