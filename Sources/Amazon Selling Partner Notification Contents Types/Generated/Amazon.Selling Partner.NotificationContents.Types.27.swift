import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionUpdate: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String
        @Named("NotificationType")
        public var notificationType: String
        @Named("PayloadVersion")
        public var payloadVersion: String
        @Named("EventTime")
        public var eventTime: String
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload
        @Named("NotificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.NotificationMetadata

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: String,
            payload: Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.NotificationMetadata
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

extension Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload.TransactionUpdateNotification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerMetadata: Hashable, Sendable, JSON.Coded {
        @Named("SellingPartnerId")
        public var sellingPartnerId: String
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("AccountType")
        public var accountType: String

        public init(sellingPartnerId: String, marketplaceId: String, accountType: String) {
            self.sellingPartnerId = sellingPartnerId
            self.marketplaceId = marketplaceId
            self.accountType = accountType
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload.TransactionUpdateNotification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedIdentifiers: Hashable, Sendable, JSON.Coded {
        @Named("RelatedIdentifierName")
        public var relatedIdentifierName: String
        @Named("RelatedIdentifierValue")
        public var relatedIdentifierValue: String

        public init(relatedIdentifierName: String, relatedIdentifierValue: String) {
            self.relatedIdentifierName = relatedIdentifierName
            self.relatedIdentifierValue = relatedIdentifierValue
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload.TransactionUpdateNotification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalAmount: Hashable, Sendable, JSON.Coded {
        @Named("CurrencyAmount")
        public var currencyAmount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String

        public init(currencyAmount: JSON.Decimal, currencyCode: String) {
            self.currencyAmount = currencyAmount
            self.currencyCode = currencyCode
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionUpdateNotification: Hashable, Sendable, JSON.Coded {
        @Named("SellingPartnerMetadata")
        public var sellingPartnerMetadata: Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload.TransactionUpdateNotification.SellingPartnerMetadata
        @Named("TransactionType")
        public var transactionType: String
        @Named("PostedDate")
        public var postedDate: String
        @Named("TotalAmount")
        public var totalAmount: Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload.TransactionUpdateNotification.TotalAmount
        @Named("RelatedIdentifiers")
        public var relatedIdentifiers: [Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload.TransactionUpdateNotification.RelatedIdentifiers]?

        public init(
            sellingPartnerMetadata: Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload.TransactionUpdateNotification.SellingPartnerMetadata,
            transactionType: String,
            postedDate: String,
            totalAmount: Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload.TransactionUpdateNotification.TotalAmount,
            relatedIdentifiers: [Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload.TransactionUpdateNotification.RelatedIdentifiers]? = nil
        ) {
            self.sellingPartnerMetadata = sellingPartnerMetadata
            self.transactionType = transactionType
            self.postedDate = postedDate
            self.totalAmount = totalAmount
            self.relatedIdentifiers = relatedIdentifiers
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TransactionUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("TransactionUpdateNotification")
        public var transactionUpdateNotification: Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload.TransactionUpdateNotification

        public init(transactionUpdateNotification: Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.Payload.TransactionUpdateNotification) {
            self.transactionUpdateNotification = transactionUpdateNotification
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TransactionUpdate {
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
