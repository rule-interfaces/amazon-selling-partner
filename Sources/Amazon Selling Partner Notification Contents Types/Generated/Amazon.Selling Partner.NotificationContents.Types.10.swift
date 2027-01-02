import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentOrderStatus: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String
        @Named("NotificationType")
        public var notificationType: String
        @Named("PayloadVersion")
        public var payloadVersion: String
        @Named("EventTime")
        public var eventTime: String
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload
        @Named("NotificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.NotificationMetadata
        @Rest
        public var additional: [String: JSON]

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: String,
            payload: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.NotificationMetadata,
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

extension Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.LineItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Product: Hashable, Sendable, JSON.Coded {
        @Named("productIdentifier")
        public var productIdentifier: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusProductIdentifier
        @Named("perUnitDeclaredValue")
        public var perUnitDeclaredValue: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusMoney?
        @Rest
        public var additional: [String: JSON]

        public init(
            productIdentifier: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusProductIdentifier,
            perUnitDeclaredValue: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusMoney? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.productIdentifier = productIdentifier
            self.perUnitDeclaredValue = perUnitDeclaredValue
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.Shipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonFacility: Hashable, Sendable, JSON.Coded {
        @Named("facilityId")
        public var facilityId: String
        @Rest
        public var additional: [String: JSON]

        public init(facilityId: String, additional: [String: JSON] = [:]) {
            self.facilityId = facilityId
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.Shipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        @Named("lineItemId")
        public var lineItemId: String
        @Named("productIdentifier")
        public var productIdentifier: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusProductIdentifier
        public var amount: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusAmount
        @Named("packageId")
        public var packageId: String?
        @Named("shipmentItemId")
        public var shipmentItemId: String?
        @Named("unitIdentifiers")
        public var unitIdentifiers: [String: [String]]?
        @Rest
        public var additional: [String: JSON]

        public init(
            lineItemId: String,
            productIdentifier: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusProductIdentifier,
            amount: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusAmount,
            packageId: String? = nil,
            shipmentItemId: String? = nil,
            unitIdentifiers: [String: [String]]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.lineItemId = lineItemId
            self.productIdentifier = productIdentifier
            self.amount = amount
            self.packageId = packageId
            self.shipmentItemId = shipmentItemId
            self.unitIdentifiers = unitIdentifiers
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.Shipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Packages: Hashable, Sendable, JSON.Coded {
        @Named("packageId")
        public var packageId: String
        public var status: String
        public var tracking: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusTracking?
        @Named("shipmentItemIds")
        public var shipmentItemIds: [String]?
        @Named("deliveryTime")
        public var deliveryTime: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            packageId: String,
            status: String,
            tracking: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusTracking? = nil,
            shipmentItemIds: [String]? = nil,
            deliveryTime: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.packageId = packageId
            self.status = status
            self.tracking = tracking
            self.shipmentItemIds = shipmentItemIds
            self.deliveryTime = deliveryTime
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        @Named("lineItemId")
        public var lineItemId: String
        public var product: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.LineItems.Product
        public var amount: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusAmount
        @Named("cancelledAmount")
        public var cancelledAmount: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusAmount?
        @Named("unfulfillableAmount")
        public var unfulfillableAmount: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusAmount?
        @Rest
        public var additional: [String: JSON]

        public init(
            lineItemId: String,
            product: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.LineItems.Product,
            amount: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusAmount,
            cancelledAmount: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusAmount? = nil,
            unfulfillableAmount: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusAmount? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.lineItemId = lineItemId
            self.product = product
            self.amount = amount
            self.cancelledAmount = cancelledAmount
            self.unfulfillableAmount = unfulfillableAmount
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipments: Hashable, Sendable, JSON.Coded {
        @Named("amazonShipmentId")
        public var amazonShipmentId: String
        public var status: String
        public var items: [Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.Shipments.Items]
        @Named("amazonFacility")
        public var amazonFacility: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.Shipments.AmazonFacility?
        public var packages: [Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.Shipments.Packages]?
        @Rest
        public var additional: [String: JSON]

        public init(
            amazonShipmentId: String,
            status: String,
            items: [Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.Shipments.Items],
            amazonFacility: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.Shipments.AmazonFacility? = nil,
            packages: [Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.Shipments.Packages]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.amazonShipmentId = amazonShipmentId
            self.status = status
            self.items = items
            self.amazonFacility = amazonFacility
            self.packages = packages
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        public var status: String
        @Named("lineItems")
        public var lineItems: [Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.LineItems]?
        public var shipments: [Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.Shipments]?
        @Rest
        public var additional: [String: JSON]

        public init(
            orderId: String,
            status: String,
            lineItems: [Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.LineItems]? = nil,
            shipments: [Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order.Shipments]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.orderId = orderId
            self.status = status
            self.lineItems = lineItems
            self.shipments = shipments
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("merchantId")
        public var merchantId: String
        @Named("eventType")
        public var eventType: String
        public var order: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order
        @Named("fulfillmentServiceId")
        public var fulfillmentServiceId: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            merchantId: String,
            eventType: String,
            order: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.Payload.Order,
            fulfillmentServiceId: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.merchantId = merchantId
            self.eventType = eventType
            self.order = order
            self.fulfillmentServiceId = fulfillmentServiceId
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus {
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
