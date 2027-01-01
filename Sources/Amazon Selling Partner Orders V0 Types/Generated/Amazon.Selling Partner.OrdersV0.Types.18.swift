import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        @Named("AmazonOrderId")
        public var amazonOrderId: String
        @Named("PurchaseDate")
        public var purchaseDate: String
        @Named("LastUpdateDate")
        public var lastUpdateDate: String
        @Named("OrderStatus")
        public var orderStatus: Amazon.`Selling Partner`.OrdersV0.Order.OrderStatus
        @Named("SellerOrderId")
        public var sellerOrderId: String?
        @Named("FulfillmentChannel")
        public var fulfillmentChannel: Amazon.`Selling Partner`.OrdersV0.Order.FulfillmentChannel?
        @Named("SalesChannel")
        public var salesChannel: String?
        @Named("OrderChannel")
        public var orderChannel: String?
        @Named("ShipServiceLevel")
        public var shipServiceLevel: String?
        @Named("OrderTotal")
        public var orderTotal: Amazon.`Selling Partner`.OrdersV0.Money?
        @Named("NumberOfItemsShipped")
        public var numberOfItemsShipped: Int64?
        @Named("NumberOfItemsUnshipped")
        public var numberOfItemsUnshipped: Int64?
        @Named("PaymentExecutionDetail")
        public var paymentExecutionDetail: [Amazon.`Selling Partner`.OrdersV0.PaymentExecutionDetailItem]?
        @Named("PaymentMethod")
        public var paymentMethod: Amazon.`Selling Partner`.OrdersV0.Order.PaymentMethod?
        @Named("PaymentMethodDetails")
        public var paymentMethodDetails: [String]?
        @Named("MarketplaceId")
        public var marketplaceId: String?
        @Named("ShipmentServiceLevelCategory")
        public var shipmentServiceLevelCategory: String?
        @Named("EasyShipShipmentStatus")
        public var easyShipShipmentStatus: Amazon.`Selling Partner`.OrdersV0.Order.EasyShipShipmentStatus?
        @Named("CbaDisplayableShippingLabel")
        public var cbaDisplayableShippingLabel: String?
        @Named("OrderType")
        public var orderType: Amazon.`Selling Partner`.OrdersV0.Order.OrderType?
        @Named("EarliestShipDate")
        public var earliestShipDate: String?
        @Named("LatestShipDate")
        public var latestShipDate: String?
        @Named("EarliestDeliveryDate")
        public var earliestDeliveryDate: String?
        @Named("LatestDeliveryDate")
        public var latestDeliveryDate: String?
        @Named("IsBusinessOrder")
        public var isBusinessOrder: Bool?
        @Named("IsPrime")
        public var isPrime: Bool?
        @Named("IsPremiumOrder")
        public var isPremiumOrder: Bool?
        @Named("IsGlobalExpressEnabled")
        public var isGlobalExpressEnabled: Bool?
        @Named("ReplacedOrderId")
        public var replacedOrderId: String?
        @Named("IsReplacementOrder")
        public var isReplacementOrder: Bool?
        @Named("PromiseResponseDueDate")
        public var promiseResponseDueDate: String?
        @Named("IsEstimatedShipDateSet")
        public var isEstimatedShipDateSet: Bool?
        @Named("IsSoldByAB")
        public var isSoldByAb: Bool?
        @Named("IsIBA")
        public var isIba: Bool?
        @Named("DefaultShipFromLocationAddress")
        public var defaultShipFromLocationAddress: Amazon.`Selling Partner`.OrdersV0.Address?
        @Named("BuyerInvoicePreference")
        public var buyerInvoicePreference: Amazon.`Selling Partner`.OrdersV0.Order.BuyerInvoicePreference?
        @Named("BuyerTaxInformation")
        public var buyerTaxInformation: Amazon.`Selling Partner`.OrdersV0.BuyerTaxInformation?
        @Named("FulfillmentInstruction")
        public var fulfillmentInstruction: Amazon.`Selling Partner`.OrdersV0.FulfillmentInstruction?
        @Named("IsISPU")
        public var isIspu: Bool?
        @Named("IsAccessPointOrder")
        public var isAccessPointOrder: Bool?
        @Named("MarketplaceTaxInfo")
        public var marketplaceTaxInfo: Amazon.`Selling Partner`.OrdersV0.MarketplaceTaxInfo?
        @Named("SellerDisplayName")
        public var sellerDisplayName: String?
        @Named("ShippingAddress")
        public var shippingAddress: Amazon.`Selling Partner`.OrdersV0.Address?
        @Named("BuyerInfo")
        public var buyerInfo: Amazon.`Selling Partner`.OrdersV0.BuyerInfo?
        @Named("AutomatedShippingSettings")
        public var automatedShippingSettings: Amazon.`Selling Partner`.OrdersV0.AutomatedShippingSettings?
        @Named("HasRegulatedItems")
        public var hasRegulatedItems: Bool?
        @Named("ElectronicInvoiceStatus")
        public var electronicInvoiceStatus: Amazon.`Selling Partner`.OrdersV0.Order.ElectronicInvoiceStatus?

        @inline(never)
        public init(
            amazonOrderId: String,
            purchaseDate: String,
            lastUpdateDate: String,
            orderStatus: Amazon.`Selling Partner`.OrdersV0.Order.OrderStatus,
            sellerOrderId: String? = nil,
            fulfillmentChannel: Amazon.`Selling Partner`.OrdersV0.Order.FulfillmentChannel? = nil,
            salesChannel: String? = nil,
            orderChannel: String? = nil,
            shipServiceLevel: String? = nil,
            orderTotal: Amazon.`Selling Partner`.OrdersV0.Money? = nil,
            numberOfItemsShipped: Int64? = nil,
            numberOfItemsUnshipped: Int64? = nil,
            paymentExecutionDetail: [Amazon.`Selling Partner`.OrdersV0.PaymentExecutionDetailItem]? = nil,
            paymentMethod: Amazon.`Selling Partner`.OrdersV0.Order.PaymentMethod? = nil,
            paymentMethodDetails: [String]? = nil,
            marketplaceId: String? = nil,
            shipmentServiceLevelCategory: String? = nil,
            easyShipShipmentStatus: Amazon.`Selling Partner`.OrdersV0.Order.EasyShipShipmentStatus? = nil,
            cbaDisplayableShippingLabel: String? = nil,
            orderType: Amazon.`Selling Partner`.OrdersV0.Order.OrderType? = nil,
            earliestShipDate: String? = nil,
            latestShipDate: String? = nil,
            earliestDeliveryDate: String? = nil,
            latestDeliveryDate: String? = nil,
            isBusinessOrder: Bool? = nil,
            isPrime: Bool? = nil,
            isPremiumOrder: Bool? = nil,
            isGlobalExpressEnabled: Bool? = nil,
            replacedOrderId: String? = nil,
            isReplacementOrder: Bool? = nil,
            promiseResponseDueDate: String? = nil,
            isEstimatedShipDateSet: Bool? = nil,
            isSoldByAb: Bool? = nil,
            isIba: Bool? = nil,
            defaultShipFromLocationAddress: Amazon.`Selling Partner`.OrdersV0.Address? = nil,
            buyerInvoicePreference: Amazon.`Selling Partner`.OrdersV0.Order.BuyerInvoicePreference? = nil,
            buyerTaxInformation: Amazon.`Selling Partner`.OrdersV0.BuyerTaxInformation? = nil,
            fulfillmentInstruction: Amazon.`Selling Partner`.OrdersV0.FulfillmentInstruction? = nil,
            isIspu: Bool? = nil,
            isAccessPointOrder: Bool? = nil,
            marketplaceTaxInfo: Amazon.`Selling Partner`.OrdersV0.MarketplaceTaxInfo? = nil,
            sellerDisplayName: String? = nil,
            shippingAddress: Amazon.`Selling Partner`.OrdersV0.Address? = nil,
            buyerInfo: Amazon.`Selling Partner`.OrdersV0.BuyerInfo? = nil,
            automatedShippingSettings: Amazon.`Selling Partner`.OrdersV0.AutomatedShippingSettings? = nil,
            hasRegulatedItems: Bool? = nil,
            electronicInvoiceStatus: Amazon.`Selling Partner`.OrdersV0.Order.ElectronicInvoiceStatus? = nil
        ) {
            self.amazonOrderId = amazonOrderId
            self.purchaseDate = purchaseDate
            self.lastUpdateDate = lastUpdateDate
            self.orderStatus = orderStatus
            self.sellerOrderId = sellerOrderId
            self.fulfillmentChannel = fulfillmentChannel
            self.salesChannel = salesChannel
            self.orderChannel = orderChannel
            self.shipServiceLevel = shipServiceLevel
            self.orderTotal = orderTotal
            self.numberOfItemsShipped = numberOfItemsShipped
            self.numberOfItemsUnshipped = numberOfItemsUnshipped
            self.paymentExecutionDetail = paymentExecutionDetail
            self.paymentMethod = paymentMethod
            self.paymentMethodDetails = paymentMethodDetails
            self.marketplaceId = marketplaceId
            self.shipmentServiceLevelCategory = shipmentServiceLevelCategory
            self.easyShipShipmentStatus = easyShipShipmentStatus
            self.cbaDisplayableShippingLabel = cbaDisplayableShippingLabel
            self.orderType = orderType
            self.earliestShipDate = earliestShipDate
            self.latestShipDate = latestShipDate
            self.earliestDeliveryDate = earliestDeliveryDate
            self.latestDeliveryDate = latestDeliveryDate
            self.isBusinessOrder = isBusinessOrder
            self.isPrime = isPrime
            self.isPremiumOrder = isPremiumOrder
            self.isGlobalExpressEnabled = isGlobalExpressEnabled
            self.replacedOrderId = replacedOrderId
            self.isReplacementOrder = isReplacementOrder
            self.promiseResponseDueDate = promiseResponseDueDate
            self.isEstimatedShipDateSet = isEstimatedShipDateSet
            self.isSoldByAb = isSoldByAb
            self.isIba = isIba
            self.defaultShipFromLocationAddress = defaultShipFromLocationAddress
            self.buyerInvoicePreference = buyerInvoicePreference
            self.buyerTaxInformation = buyerTaxInformation
            self.fulfillmentInstruction = fulfillmentInstruction
            self.isIspu = isIspu
            self.isAccessPointOrder = isAccessPointOrder
            self.marketplaceTaxInfo = marketplaceTaxInfo
            self.sellerDisplayName = sellerDisplayName
            self.shippingAddress = shippingAddress
            self.buyerInfo = buyerInfo
            self.automatedShippingSettings = automatedShippingSettings
            self.hasRegulatedItems = hasRegulatedItems
            self.electronicInvoiceStatus = electronicInvoiceStatus
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Order.OrderStatus {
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

extension Amazon.`Selling Partner`.OrdersV0.Order.FulfillmentChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MFN": .mfn
            case "AFN": .afn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mfn: "MFN"
        case .afn: "AFN"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Order.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COD": .cod
            case "CVS": .cvs
            case "Other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cod: "COD"
        case .cvs: "CVS"
        case .other: "Other"
        case .otherValue(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Order.EasyShipShipmentStatus {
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

extension Amazon.`Selling Partner`.OrdersV0.Order.OrderType {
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

extension Amazon.`Selling Partner`.OrdersV0.Order.BuyerInvoicePreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDIVIDUAL": .individual
            case "BUSINESS": .business
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "INDIVIDUAL"
        case .business: "BUSINESS"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Order.ElectronicInvoiceStatus {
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

extension Amazon.`Selling Partner`.OrdersV0.Order {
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

extension Amazon.`Selling Partner`.OrdersV0.Order {
    public enum FulfillmentChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mfn
        case afn
        case other(String)
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Order {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cod
        case cvs
        case other
        case otherValue(String)
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Order {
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

extension Amazon.`Selling Partner`.OrdersV0.Order {
    public enum OrderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standardOrder
        case longLeadTimeOrder
        case preorder
        case backOrder
        case sourcingOnDemandOrder
        case other(String)
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Order {
    public enum BuyerInvoicePreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case business
        case other(String)
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Order {
    public enum ElectronicInvoiceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRequired
        case notFound
        case processing
        case errored
        case accepted
        case other(String)
    }
}
