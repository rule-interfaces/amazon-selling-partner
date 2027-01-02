public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingsItemMfnQuantityChange: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String
        @Named("NotificationType")
        public let notificationType: Amazon.`Selling Partner`.NotificationContents.ListingsItemMfnQuantityChange.NotificationType
        @Named("PayloadVersion")
        public var payloadVersion: String
        @Named("EventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemMfnQuantityChange.Payload
        @Named("NotificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemMfnQuantityChange.NotificationMetadata

        public init(
            notificationVersion: String,
            payloadVersion: String,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemMfnQuantityChange.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemMfnQuantityChange.NotificationMetadata
        ) {
            self.notificationVersion = notificationVersion
            self.payloadVersion = payloadVersion
            self.eventTime = eventTime
            self.payload = payload
            self.notificationMetadata = notificationMetadata
            self.notificationType = .listingsItemMfnQuantityChange
        }

        private init(
            notificationVersion: String,
            notificationType: Amazon.`Selling Partner`.NotificationContents.ListingsItemMfnQuantityChange.NotificationType,
            payloadVersion: String,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemMfnQuantityChange.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemMfnQuantityChange.NotificationMetadata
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

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemMfnQuantityChange.NotificationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemMfnQuantityChange {
    public enum NotificationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listingsItemMfnQuantityChange = "LISTINGS_ITEM_MFN_QUANTITY_CHANGE"
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemMfnQuantityChange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("SellerId")
        public var sellerId: String
        @Named("FulfillmentChannelCode")
        public var fulfillmentChannelCode: String
        @Named("Sku")
        public var sku: String
        @Named("Quantity")
        public var quantity: Int64

        public init(sellerId: String, fulfillmentChannelCode: String, sku: String, quantity: Int64) {
            self.sellerId = sellerId
            self.fulfillmentChannelCode = fulfillmentChannelCode
            self.sku = sku
            self.quantity = quantity
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemMfnQuantityChange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationMetadata: Hashable, Sendable, JSON.Coded {
        @Named("ApplicationId")
        public var applicationId: String
        @Named("SubscriptionId")
        public var subscriptionId: String
        @Named("PublishTime")
        public var publishTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("NotificationId")
        public var notificationId: String

        public init(applicationId: String, subscriptionId: String, publishTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, notificationId: String) {
            self.applicationId = applicationId
            self.subscriptionId = subscriptionId
            self.publishTime = publishTime
            self.notificationId = notificationId
        }
    }
}
