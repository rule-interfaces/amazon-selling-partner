import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderChange: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String
        @Named("NotificationType")
        public var notificationType: String
        @Named("PayloadVersion")
        public var payloadVersion: String
        @Named("EventTime")
        public var eventTime: String
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload
        @Named("NotificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.OrderChange.NotificationMetadata

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: String,
            payload: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.OrderChange.NotificationMetadata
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

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.NotificationLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OrderItemLevel": .orderItemLevel
            case "OrderLevel": .orderLevel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .orderItemLevel: "OrderItemLevel"
        case .orderLevel: "OrderLevel"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.OrderChangeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BuyerRequestedChange": .buyerRequestedChange
            case "DeliveryTipChange": .deliveryTipChange
            case "OrderStatusChange": .orderStatusChange
            case "PreFulfillmentStatusChange": .preFulfillmentStatusChange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyerRequestedChange: "BuyerRequestedChange"
        case .deliveryTipChange: "DeliveryTipChange"
        case .orderStatusChange: "OrderStatusChange"
        case .preFulfillmentStatusChange: "PreFulfillmentStatusChange"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Unshipped": .unshipped
            case "PartiallyShipped": .partiallyShipped
            case "Shipped": .shipped
            case "Canceled": .canceled
            case "Unfulfillable": .unfulfillable
            case "InvoiceUnconfirmed": .invoiceUnconfirmed
            case "PendingAvailability": .pendingAvailability
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .unshipped: "Unshipped"
        case .partiallyShipped: "PartiallyShipped"
        case .shipped: "Shipped"
        case .canceled: "Canceled"
        case .unfulfillable: "Unfulfillable"
        case .invoiceUnconfirmed: "InvoiceUnconfirmed"
        case .pendingAvailability: "PendingAvailability"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.FulfillmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AFN": .afn
            case "MFN": .mfn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .afn: "AFN"
        case .mfn: "MFN"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "StandardOrder": .standardOrder
            case "LongLeadTimeOrder": .longLeadTimeOrder
            case "Preorder": .preorder
            case "BackOrder": .backOrder
            case "SourcingOnDemandOrder": .sourcingOnDemandOrder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standardOrder: "StandardOrder"
        case .longLeadTimeOrder: "LongLeadTimeOrder"
        case .preorder: "Preorder"
        case .backOrder: "BackOrder"
        case .sourcingOnDemandOrder: "SourcingOnDemandOrder"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderPrograms {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Business": .business
            case "Prime": .prime
            case "Premium": .premium
            case "IBA": .iba
            case "Replacement": .replacement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "Business"
        case .prime: "Prime"
        case .premium: "Premium"
        case .iba: "IBA"
        case .replacement: "Replacement"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.ShippingPrograms {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ShipDateSet": .shipDateSet
            case "GlobalExpress": .globalExpress
            case "ISPU": .ispu
            case "AccessPoint": .accessPoint
            case "TFM": .tfm
            case "EasyShip": .easyShip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shipDateSet: "ShipDateSet"
        case .globalExpress: "GlobalExpress"
        case .ispu: "ISPU"
        case .accessPoint: "AccessPoint"
        case .tfm: "TFM"
        case .easyShip: "EasyShip"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.EasyShipShipmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PendingSchedule": .pendingSchedule
            case "PendingPickUp": .pendingPickUp
            case "PendingDropOff": .pendingDropOff
            case "LabelCanceled": .labelCanceled
            case "PickedUp": .pickedUp
            case "DroppedOff": .droppedOff
            case "AtOriginFC": .atOriginFc
            case "AtDestinationFC": .atDestinationFc
            case "Delivered": .delivered
            case "RejectedByBuyer": .rejectedByBuyer
            case "Undeliverable": .undeliverable
            case "ReturningToSeller": .returningToSeller
            case "ReturnedToSeller": .returnedToSeller
            case "Lost": .lost
            case "OutForDelivery": .outForDelivery
            case "Damaged": .damaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingSchedule: "PendingSchedule"
        case .pendingPickUp: "PendingPickUp"
        case .pendingDropOff: "PendingDropOff"
        case .labelCanceled: "LabelCanceled"
        case .pickedUp: "PickedUp"
        case .droppedOff: "DroppedOff"
        case .atOriginFc: "AtOriginFC"
        case .atDestinationFc: "AtDestinationFC"
        case .delivered: "Delivered"
        case .rejectedByBuyer: "RejectedByBuyer"
        case .undeliverable: "Undeliverable"
        case .returningToSeller: "ReturningToSeller"
        case .returnedToSeller: "ReturnedToSeller"
        case .lost: "Lost"
        case .outForDelivery: "OutForDelivery"
        case .damaged: "Damaged"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.ElectronicInvoiceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NotRequired": .notRequired
            case "NotFound": .notFound
            case "Processing": .processing
            case "Errored": .errored
            case "Accepted": .accepted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notRequired: "NotRequired"
        case .notFound: "NotFound"
        case .processing: "Processing"
        case .errored: "Errored"
        case .accepted: "Accepted"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderItems.OrderItemStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Unshipped": .unshipped
            case "Shipped": .shipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unshipped: "Unshipped"
        case .shipped: "Shipped"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderItems {
    public enum OrderItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unshipped
        case shipped
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary {
    public enum OrderStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case unshipped
        case partiallyShipped
        case shipped
        case canceled
        case unfulfillable
        case invoiceUnconfirmed
        case pendingAvailability
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary {
    public enum FulfillmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case afn
        case mfn
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary {
    public enum OrderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standardOrder
        case longLeadTimeOrder
        case preorder
        case backOrder
        case sourcingOnDemandOrder
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary {
    public enum OrderPrograms: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case prime
        case premium
        case iba
        case replacement
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary {
    public enum ShippingPrograms: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shipDateSet
        case globalExpress
        case ispu
        case accessPoint
        case tfm
        case easyShip
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary {
    public enum EasyShipShipmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingSchedule
        case pendingPickUp
        case pendingDropOff
        case labelCanceled
        case pickedUp
        case droppedOff
        case atOriginFc
        case atDestinationFc
        case delivered
        case rejectedByBuyer
        case undeliverable
        case returningToSeller
        case returnedToSeller
        case lost
        case outForDelivery
        case damaged
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary {
    public enum ElectronicInvoiceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRequired
        case notFound
        case processing
        case errored
        case accepted
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItems: Hashable, Sendable, JSON.Coded {
        @Named("OrderItemId")
        public var orderItemId: String
        @Named("SellerSKU")
        public var sellerSku: String
        @Named("Quantity")
        public var quantity: Int64
        @Named("SupplySourceId")
        public var supplySourceId: String?
        @Named("OrderItemStatus")
        public var orderItemStatus: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderItems.OrderItemStatus?
        @Named("QuantityShipped")
        public var quantityShipped: Int64?
        @Named("IsBuyerRequestedCancel")
        public var isBuyerRequestedCancel: Bool?
        @Named("ItemEarliestDeliveryDate")
        public var itemEarliestDeliveryDate: String?
        @Named("ItemLatestDeliveryDate")
        public var itemLatestDeliveryDate: String?

        public init(
            orderItemId: String,
            sellerSku: String,
            quantity: Int64,
            supplySourceId: String? = nil,
            orderItemStatus: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderItems.OrderItemStatus? = nil,
            quantityShipped: Int64? = nil,
            isBuyerRequestedCancel: Bool? = nil,
            itemEarliestDeliveryDate: String? = nil,
            itemLatestDeliveryDate: String? = nil
        ) {
            self.orderItemId = orderItemId
            self.sellerSku = sellerSku
            self.quantity = quantity
            self.supplySourceId = supplySourceId
            self.orderItemStatus = orderItemStatus
            self.quantityShipped = quantityShipped
            self.isBuyerRequestedCancel = isBuyerRequestedCancel
            self.itemEarliestDeliveryDate = itemEarliestDeliveryDate
            self.itemLatestDeliveryDate = itemLatestDeliveryDate
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification {
    public enum NotificationLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orderItemLevel
        case orderLevel
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification {
    public enum OrderChangeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyerRequestedChange
        case deliveryTipChange
        case orderStatusChange
        case preFulfillmentStatusChange
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification {
    @Coded(keys: .snake)
    public struct OrderChangeTrigger: Hashable, Sendable, JSON.Coded {
        @Named("ChangeReason")
        public var changeReason: String
        @Named("TimeOfOrderChange")
        public var timeOfOrderChange: String?

        public init(changeReason: String, timeOfOrderChange: String? = nil) {
            self.changeReason = changeReason
            self.timeOfOrderChange = timeOfOrderChange
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("OrderStatus")
        public var orderStatus: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderStatus
        @Named("FulfillmentType")
        public var fulfillmentType: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.FulfillmentType
        @Named("OrderType")
        public var orderType: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderType
        @Named("OrderItems")
        public var orderItems: [Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderItems]
        @Named("PreFulfillmentStatus")
        public var preFulfillmentStatus: String?
        @Named("PurchaseDate")
        public var purchaseDate: String?
        @Named("DestinationPostalCode")
        public var destinationPostalCode: String?
        @Named("NumberOfItemsShipped")
        public var numberOfItemsShipped: Int64?
        @Named("NumberOfItemsUnshipped")
        public var numberOfItemsUnshipped: Int64?
        @Named("EarliestDeliveryDate")
        public var earliestDeliveryDate: String?
        @Named("LatestDeliveryDate")
        public var latestDeliveryDate: String?
        @Named("EarliestShipDate")
        public var earliestShipDate: String?
        @Named("LatestShipDate")
        public var latestShipDate: String?
        @Named("CancelNotifyDate")
        public var cancelNotifyDate: String?
        @Named("OrderPrograms")
        public var orderPrograms: [Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderPrograms]?
        @Named("ShippingPrograms")
        public var shippingPrograms: [Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.ShippingPrograms]?
        @Named("EasyShipShipmentStatus")
        public var easyShipShipmentStatus: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.EasyShipShipmentStatus?
        @Named("ElectronicInvoiceStatus")
        public var electronicInvoiceStatus: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.ElectronicInvoiceStatus?

        public init(
            marketplaceId: String,
            orderStatus: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderStatus,
            fulfillmentType: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.FulfillmentType,
            orderType: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderType,
            orderItems: [Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderItems],
            preFulfillmentStatus: String? = nil,
            purchaseDate: String? = nil,
            destinationPostalCode: String? = nil,
            numberOfItemsShipped: Int64? = nil,
            numberOfItemsUnshipped: Int64? = nil,
            earliestDeliveryDate: String? = nil,
            latestDeliveryDate: String? = nil,
            earliestShipDate: String? = nil,
            latestShipDate: String? = nil,
            cancelNotifyDate: String? = nil,
            orderPrograms: [Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.OrderPrograms]? = nil,
            shippingPrograms: [Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.ShippingPrograms]? = nil,
            easyShipShipmentStatus: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.EasyShipShipmentStatus? = nil,
            electronicInvoiceStatus: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary.ElectronicInvoiceStatus? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.orderStatus = orderStatus
            self.fulfillmentType = fulfillmentType
            self.orderType = orderType
            self.orderItems = orderItems
            self.preFulfillmentStatus = preFulfillmentStatus
            self.purchaseDate = purchaseDate
            self.destinationPostalCode = destinationPostalCode
            self.numberOfItemsShipped = numberOfItemsShipped
            self.numberOfItemsUnshipped = numberOfItemsUnshipped
            self.earliestDeliveryDate = earliestDeliveryDate
            self.latestDeliveryDate = latestDeliveryDate
            self.earliestShipDate = earliestShipDate
            self.latestShipDate = latestShipDate
            self.cancelNotifyDate = cancelNotifyDate
            self.orderPrograms = orderPrograms
            self.shippingPrograms = shippingPrograms
            self.easyShipShipmentStatus = easyShipShipmentStatus
            self.electronicInvoiceStatus = electronicInvoiceStatus
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderChangeNotification: Hashable, Sendable, JSON.Coded {
        @Named("NotificationLevel")
        public var notificationLevel: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.NotificationLevel
        @Named("SellerId")
        public var sellerId: String
        @Named("AmazonOrderId")
        public var amazonOrderId: String
        @Named("OrderChangeType")
        public var orderChangeType: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.OrderChangeType
        @Named("OrderChangeTrigger")
        public var orderChangeTrigger: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.OrderChangeTrigger
        @Named("Summary")
        public var summary: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary

        public init(
            notificationLevel: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.NotificationLevel,
            sellerId: String,
            amazonOrderId: String,
            orderChangeType: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.OrderChangeType,
            orderChangeTrigger: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.OrderChangeTrigger,
            summary: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification.Summary
        ) {
            self.notificationLevel = notificationLevel
            self.sellerId = sellerId
            self.amazonOrderId = amazonOrderId
            self.orderChangeType = orderChangeType
            self.orderChangeTrigger = orderChangeTrigger
            self.summary = summary
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("OrderChangeNotification")
        public var orderChangeNotification: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification

        public init(orderChangeNotification: Amazon.`Selling Partner`.NotificationContents.OrderChange.Payload.OrderChangeNotification) {
            self.orderChangeNotification = orderChangeNotification
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.OrderChange {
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
