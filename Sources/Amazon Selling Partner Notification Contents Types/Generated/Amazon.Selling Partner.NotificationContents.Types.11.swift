import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemInventoryEventChange: Hashable, Sendable, JSON.Coded {
        @Named("notificationVersion")
        public var notificationVersion: String
        @Named("notificationType")
        public var notificationType: String
        @Named("payloadVersion")
        public var payloadVersion: String
        @Named("eventTime")
        public var eventTime: String
        public var payload: Amazon.`Selling Partner`.NotificationContents.ItemInventoryEventChangePayload
        @Named("notificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ItemInventoryEventChangeNotificationMetadata

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: String,
            payload: Amazon.`Selling Partner`.NotificationContents.ItemInventoryEventChangePayload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ItemInventoryEventChangeNotificationMetadata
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
