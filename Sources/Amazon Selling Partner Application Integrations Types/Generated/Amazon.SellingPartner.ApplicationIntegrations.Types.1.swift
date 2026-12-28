import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ApplicationIntegrations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateNotificationResponse: Hashable, Sendable, JSON.Coded {
        @Named("notificationId")
        public var notificationId: String?

        public init(notificationId: String? = nil) {
            self.notificationId = notificationId
        }
    }
}
