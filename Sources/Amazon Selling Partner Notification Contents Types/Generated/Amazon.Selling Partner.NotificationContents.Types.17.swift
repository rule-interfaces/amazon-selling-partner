public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingsItemStatusChange: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String
        @Named("NotificationType")
        public var notificationType: String
        @Named("PayloadVersion")
        public var payloadVersion: String
        @Named("EventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemStatusChange.Payload
        @Named("NotificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemStatusChange.NotificationMetadata

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            payload: Amazon.`Selling Partner`.NotificationContents.ListingsItemStatusChange.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.ListingsItemStatusChange.NotificationMetadata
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

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemStatusChange.Payload.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUYABLE": .buyable
            case "DISCOVERABLE": .discoverable
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyable: "BUYABLE"
        case .discoverable: "DISCOVERABLE"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemStatusChange.Payload {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyable
        case discoverable
        case deleted
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemStatusChange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("SellerId")
        public var sellerId: String
        @Named("Sku")
        public var sku: String
        @Named("Status")
        public var status: [Amazon.`Selling Partner`.NotificationContents.ListingsItemStatusChange.Payload.Status]
        @Named("MarketplaceId")
        public var marketplaceId: String?
        @Named("Asin")
        public var asin: String?
        @Named("CreatedDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            sellerId: String,
            sku: String,
            status: [Amazon.`Selling Partner`.NotificationContents.ListingsItemStatusChange.Payload.Status],
            marketplaceId: String? = nil,
            asin: String? = nil,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.sellerId = sellerId
            self.sku = sku
            self.status = status
            self.marketplaceId = marketplaceId
            self.asin = asin
            self.createdDate = createdDate
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ListingsItemStatusChange {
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
