import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FBAOutboundShipmentStatus: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String
        @Named("NotificationType")
        public var notificationType: String
        @Named("PayloadVersion")
        public var payloadVersion: String
        @Named("EventTime")
        public var eventTime: String
        @Named("NotificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.FBAOutboundShipmentStatus.NotificationMetadata
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.FBAOutboundShipmentStatus.Payload
        @Rest
        public var additional: [String: JSON]

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: String,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.FBAOutboundShipmentStatus.NotificationMetadata,
            payload: Amazon.`Selling Partner`.NotificationContents.FBAOutboundShipmentStatus.Payload,
            additional: [String: JSON] = [:]
        ) {
            self.notificationVersion = notificationVersion
            self.notificationType = notificationType
            self.payloadVersion = payloadVersion
            self.eventTime = eventTime
            self.notificationMetadata = notificationMetadata
            self.payload = payload
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FBAOutboundShipmentStatus.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FBAOutboundShipmentStatusNotification: Hashable, Sendable, JSON.Coded {
        @Named("SellerId")
        public var sellerId: String
        @Named("AmazonOrderId")
        public var amazonOrderId: String
        @Named("AmazonShipmentId")
        public var amazonShipmentId: String
        @Named("ShipmentStatus")
        public var shipmentStatus: String

        public init(sellerId: String, amazonOrderId: String, amazonShipmentId: String, shipmentStatus: String) {
            self.sellerId = sellerId
            self.amazonOrderId = amazonOrderId
            self.amazonShipmentId = amazonShipmentId
            self.shipmentStatus = shipmentStatus
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FBAOutboundShipmentStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationMetadata: Hashable, Sendable, JSON.Coded {
        @Named("ApplicationId")
        public var applicationId: String
        @Named("SubscriptionId")
        public var subscriptionId: String
        @Named("PublishTime")
        public var publishTime: String
        @Named("NotificationId")
        public var notificationId: String

        public init(applicationId: String, subscriptionId: String, publishTime: String, notificationId: String) {
            self.applicationId = applicationId
            self.subscriptionId = subscriptionId
            self.publishTime = publishTime
            self.notificationId = notificationId
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FBAOutboundShipmentStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("FBAOutboundShipmentStatusNotification")
        public var fbaOutboundShipmentStatusNotification: Amazon.`Selling Partner`.NotificationContents.FBAOutboundShipmentStatus.Payload.FBAOutboundShipmentStatusNotification

        public init(fbaOutboundShipmentStatusNotification: Amazon.`Selling Partner`.NotificationContents.FBAOutboundShipmentStatus.Payload.FBAOutboundShipmentStatusNotification) {
            self.fbaOutboundShipmentStatusNotification = fbaOutboundShipmentStatusNotification
        }
    }
}
