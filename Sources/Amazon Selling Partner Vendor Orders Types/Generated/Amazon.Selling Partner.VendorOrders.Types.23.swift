public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItemStatus: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        @Named("netCost")
        public var netCost: Amazon.`Selling Partner`.VendorOrders.Money?
        @Named("listPrice")
        public var listPrice: Amazon.`Selling Partner`.VendorOrders.Money?
        @Named("orderedQuantity")
        public var orderedQuantity: Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.OrderedQuantity?
        @Named("acknowledgementStatus")
        public var acknowledgementStatus: Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.AcknowledgementStatus?
        @Named("receivingStatus")
        public var receivingStatus: Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.ReceivingStatus?

        public init(
            itemSequenceNumber: String,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            netCost: Amazon.`Selling Partner`.VendorOrders.Money? = nil,
            listPrice: Amazon.`Selling Partner`.VendorOrders.Money? = nil,
            orderedQuantity: Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.OrderedQuantity? = nil,
            acknowledgementStatus: Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.AcknowledgementStatus? = nil,
            receivingStatus: Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.ReceivingStatus? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.buyerProductIdentifier = buyerProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
            self.netCost = netCost
            self.listPrice = listPrice
            self.orderedQuantity = orderedQuantity
            self.acknowledgementStatus = acknowledgementStatus
            self.receivingStatus = receivingStatus
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.AcknowledgementStatus.ConfirmationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCEPTED": .accepted
            case "PARTIALLY_ACCEPTED": .partiallyAccepted
            case "REJECTED": .rejected
            case "UNCONFIRMED": .unconfirmed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "ACCEPTED"
        case .partiallyAccepted: "PARTIALLY_ACCEPTED"
        case .rejected: "REJECTED"
        case .unconfirmed: "UNCONFIRMED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.AcknowledgementStatus {
    public enum ConfirmationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case partiallyAccepted
        case rejected
        case unconfirmed
        case other(String)
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.ReceivingStatus.ReceiveStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_RECEIVED": .notReceived
            case "PARTIALLY_RECEIVED": .partiallyReceived
            case "RECEIVED": .received
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notReceived: "NOT_RECEIVED"
        case .partiallyReceived: "PARTIALLY_RECEIVED"
        case .received: "RECEIVED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.ReceivingStatus {
    public enum ReceiveStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notReceived
        case partiallyReceived
        case received
        case other(String)
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderItemStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderedQuantity: Hashable, Sendable, JSON.Coded {
        @Named("orderedQuantity")
        public var orderedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity?
        @Named("orderedQuantityDetails")
        public var orderedQuantityDetails: [Amazon.`Selling Partner`.VendorOrders.OrderedQuantityDetails]?

        public init(orderedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity? = nil, orderedQuantityDetails: [Amazon.`Selling Partner`.VendorOrders.OrderedQuantityDetails]? = nil) {
            self.orderedQuantity = orderedQuantity
            self.orderedQuantityDetails = orderedQuantityDetails
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderItemStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcknowledgementStatus: Hashable, Sendable, JSON.Coded {
        @Named("confirmationStatus")
        public var confirmationStatus: Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.AcknowledgementStatus.ConfirmationStatus?
        @Named("acceptedQuantity")
        public var acceptedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity?
        @Named("rejectedQuantity")
        public var rejectedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity?
        @Named("acknowledgementStatusDetails")
        public var acknowledgementStatusDetails: [Amazon.`Selling Partner`.VendorOrders.AcknowledgementStatusDetails]?

        public init(
            confirmationStatus: Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.AcknowledgementStatus.ConfirmationStatus? = nil,
            acceptedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity? = nil,
            rejectedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity? = nil,
            acknowledgementStatusDetails: [Amazon.`Selling Partner`.VendorOrders.AcknowledgementStatusDetails]? = nil
        ) {
            self.confirmationStatus = confirmationStatus
            self.acceptedQuantity = acceptedQuantity
            self.rejectedQuantity = rejectedQuantity
            self.acknowledgementStatusDetails = acknowledgementStatusDetails
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderItemStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceivingStatus: Hashable, Sendable, JSON.Coded {
        @Named("receiveStatus")
        public var receiveStatus: Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.ReceivingStatus.ReceiveStatus?
        @Named("receivedQuantity")
        public var receivedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity?
        @Named("lastReceiveDate")
        public var lastReceiveDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            receiveStatus: Amazon.`Selling Partner`.VendorOrders.OrderItemStatus.ReceivingStatus.ReceiveStatus? = nil,
            receivedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity? = nil,
            lastReceiveDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.receiveStatus = receiveStatus
            self.receivedQuantity = receivedQuantity
            self.lastReceiveDate = lastReceiveDate
        }
    }
}
