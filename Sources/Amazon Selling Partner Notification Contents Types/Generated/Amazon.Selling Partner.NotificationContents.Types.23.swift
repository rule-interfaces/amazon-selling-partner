import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTrackingMilestoneChanged: Hashable, Sendable, JSON.Coded {
        @Named("notificationVersion")
        public var notificationVersion: String
        @Named("notificationType")
        public var notificationType: String
        @Named("payloadVersion")
        public var payloadVersion: String
        @Named("eventTime")
        public var eventTime: String
        @Named("notificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedNotificationMetadata
        public var payload: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedPayload

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: String,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedNotificationMetadata,
            payload: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedPayload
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
