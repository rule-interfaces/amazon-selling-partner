import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductTypeDefinitionsChange: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String
        @Named("NotificationType")
        public var notificationType: String
        @Named("PayloadVersion")
        public var payloadVersion: String
        @Named("EventTime")
        public var eventTime: String
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.ProductTypeDefinitionsChange.Payload
        @Named("NotificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ProductTypeDefinitionsChange.NotificationMetadata
        @Rest
        public var additional: [String: JSON]

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: String,
            payload: Amazon.`Selling Partner`.NotificationContents.ProductTypeDefinitionsChange.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ProductTypeDefinitionsChange.NotificationMetadata,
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

extension Amazon.`Selling Partner`.NotificationContents.ProductTypeDefinitionsChange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("AccountId")
        public var accountId: String
        @Named("ProductTypeVersion")
        public var productTypeVersion: String
        @Named("MarketplaceId")
        public var marketplaceId: String?
        @Named("NewProductTypes")
        public var newProductTypes: [JSON]?
        @Rest
        public var additional: [String: JSON]

        public init(accountId: String, productTypeVersion: String, marketplaceId: String? = nil, newProductTypes: [JSON]? = nil, additional: [String: JSON] = [:]) {
            self.accountId = accountId
            self.productTypeVersion = productTypeVersion
            self.marketplaceId = marketplaceId
            self.newProductTypes = newProductTypes
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ProductTypeDefinitionsChange {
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
