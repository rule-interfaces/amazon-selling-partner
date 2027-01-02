import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemProductTypeChange: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String
        @Named("NotificationType")
        public var notificationType: String
        @Named("PayloadVersion")
        public var payloadVersion: String
        @Named("EventTime")
        public var eventTime: String
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.ItemProductTypeChange.Payload
        @Named("NotificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ItemProductTypeChange.NotificationMetadata
        @Rest
        public var additional: [String: JSON]

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: String,
            payload: Amazon.`Selling Partner`.NotificationContents.ItemProductTypeChange.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ItemProductTypeChange.NotificationMetadata,
            additional: [String: JSON] = [:]
        ) {
            self.notificationVersion = notificationVersion
            self.notificationType = notificationType
            self.payloadVersion = payloadVersion
            self.eventTime = eventTime
            self.payload = payload
            self.notificationMetadata = notificationMetadata
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ItemProductTypeChange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("Asin")
        public var asin: String
        @Named("PreviousProductType")
        public var previousProductType: String
        @Named("CurrentProductType")
        public var currentProductType: String
        @Rest
        public var additional: [String: JSON]

        public init(marketplaceId: String, asin: String, previousProductType: String, currentProductType: String, additional: [String: JSON] = [:]) {
            self.marketplaceId = marketplaceId
            self.asin = asin
            self.previousProductType = previousProductType
            self.currentProductType = currentProductType
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ItemProductTypeChange {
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
        @Rest
        public var additional: [String: JSON]

        public init(applicationId: String, subscriptionId: String, publishTime: String, notificationId: String, additional: [String: JSON] = [:]) {
            self.applicationId = applicationId
            self.subscriptionId = subscriptionId
            self.publishTime = publishTime
            self.notificationId = notificationId
            self.additional = additional
        }
    }
}
