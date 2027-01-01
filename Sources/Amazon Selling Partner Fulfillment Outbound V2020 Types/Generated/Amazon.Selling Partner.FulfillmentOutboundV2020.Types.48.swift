public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentOrder: Hashable, Sendable, JSON.Coded {
        @Named("sellerFulfillmentOrderId")
        public var sellerFulfillmentOrderId: String
        @Named("displayableOrderId")
        public var displayableOrderId: String
        @Named("displayableOrderDate")
        public var displayableOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("displayableOrderComment")
        public var displayableOrderComment: String
        @Named("shippingSpeedCategory")
        public var shippingSpeedCategory: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder.ShippingSpeedCategory
        @Named("destinationAddress")
        public var destinationAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address
        @Named("receivedDate")
        public var receivedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("fulfillmentOrderStatus")
        public var fulfillmentOrderStatus: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder.FulfillmentOrderStatus
        @Named("statusUpdatedDate")
        public var statusUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceId")
        public var marketplaceId: String?
        @Named("deliveryWindow")
        public var deliveryWindow: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryWindow?
        @Named("fulfillmentAction")
        public var fulfillmentAction: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder.FulfillmentAction?
        @Named("fulfillmentPolicy")
        public var fulfillmentPolicy: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder.FulfillmentPolicy?
        @Named("codSettings")
        public var codSettings: Amazon.`Selling Partner`.FulfillmentOutboundV2020.CODSettings?
        @Named("notificationEmails")
        public var notificationEmails: [String]?
        @Named("featureConstraints")
        public var featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]?

        @inline(never)
        public init(
            sellerFulfillmentOrderId: String,
            displayableOrderId: String,
            displayableOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            displayableOrderComment: String,
            shippingSpeedCategory: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder.ShippingSpeedCategory,
            destinationAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address,
            receivedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            fulfillmentOrderStatus: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder.FulfillmentOrderStatus,
            statusUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceId: String? = nil,
            deliveryWindow: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryWindow? = nil,
            fulfillmentAction: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder.FulfillmentAction? = nil,
            fulfillmentPolicy: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder.FulfillmentPolicy? = nil,
            codSettings: Amazon.`Selling Partner`.FulfillmentOutboundV2020.CODSettings? = nil,
            notificationEmails: [String]? = nil,
            featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]? = nil
        ) {
            self.sellerFulfillmentOrderId = sellerFulfillmentOrderId
            self.displayableOrderId = displayableOrderId
            self.displayableOrderDate = displayableOrderDate
            self.displayableOrderComment = displayableOrderComment
            self.shippingSpeedCategory = shippingSpeedCategory
            self.destinationAddress = destinationAddress
            self.receivedDate = receivedDate
            self.fulfillmentOrderStatus = fulfillmentOrderStatus
            self.statusUpdatedDate = statusUpdatedDate
            self.marketplaceId = marketplaceId
            self.deliveryWindow = deliveryWindow
            self.fulfillmentAction = fulfillmentAction
            self.fulfillmentPolicy = fulfillmentPolicy
            self.codSettings = codSettings
            self.notificationEmails = notificationEmails
            self.featureConstraints = featureConstraints
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder.ShippingSpeedCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard": .standard
            case "Expedited": .expedited
            case "Priority": .priority
            case "ScheduledDelivery": .scheduledDelivery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "Standard"
        case .expedited: "Expedited"
        case .priority: "Priority"
        case .scheduledDelivery: "ScheduledDelivery"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder.FulfillmentAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Ship": .ship
            case "Hold": .hold
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ship: "Ship"
        case .hold: "Hold"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder.FulfillmentPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FillOrKill": .fillOrKill
            case "FillAll": .fillAll
            case "FillAllAvailable": .fillAllAvailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fillOrKill: "FillOrKill"
        case .fillAll: "FillAll"
        case .fillAllAvailable: "FillAllAvailable"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder.FulfillmentOrderStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "New": .new
            case "Received": .received
            case "Planning": .planning
            case "Processing": .processing
            case "Cancelled": .cancelled
            case "Complete": .complete
            case "CompletePartialled": .completePartialled
            case "Unfulfillable": .unfulfillable
            case "Invalid": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "New"
        case .received: "Received"
        case .planning: "Planning"
        case .processing: "Processing"
        case .cancelled: "Cancelled"
        case .complete: "Complete"
        case .completePartialled: "CompletePartialled"
        case .unfulfillable: "Unfulfillable"
        case .invalid: "Invalid"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder {
    public enum ShippingSpeedCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case expedited
        case priority
        case scheduledDelivery
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder {
    public enum FulfillmentAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ship
        case hold
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder {
    public enum FulfillmentPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fillOrKill
        case fillAll
        case fillAllAvailable
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder {
    public enum FulfillmentOrderStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case received
        case planning
        case processing
        case cancelled
        case complete
        case completePartialled
        case unfulfillable
        case invalid
        case other(String)
    }
}
