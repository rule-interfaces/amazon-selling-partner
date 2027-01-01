public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItemAcknowledgement: Hashable, Sendable, JSON.Coded {
        @Named("acknowledgementCode")
        public var acknowledgementCode: Amazon.`Selling Partner`.VendorOrders.OrderItemAcknowledgement.AcknowledgementCode
        @Named("acknowledgedQuantity")
        public var acknowledgedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity
        @Named("scheduledShipDate")
        public var scheduledShipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("scheduledDeliveryDate")
        public var scheduledDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("rejectionReason")
        public var rejectionReason: Amazon.`Selling Partner`.VendorOrders.OrderItemAcknowledgement.RejectionReason?

        public init(
            acknowledgementCode: Amazon.`Selling Partner`.VendorOrders.OrderItemAcknowledgement.AcknowledgementCode,
            acknowledgedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity,
            scheduledShipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rejectionReason: Amazon.`Selling Partner`.VendorOrders.OrderItemAcknowledgement.RejectionReason? = nil
        ) {
            self.acknowledgementCode = acknowledgementCode
            self.acknowledgedQuantity = acknowledgedQuantity
            self.scheduledShipDate = scheduledShipDate
            self.scheduledDeliveryDate = scheduledDeliveryDate
            self.rejectionReason = rejectionReason
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderItemAcknowledgement.AcknowledgementCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Accepted": .accepted
            case "Backordered": .backordered
            case "Rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "Accepted"
        case .backordered: "Backordered"
        case .rejected: "Rejected"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderItemAcknowledgement.RejectionReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TemporarilyUnavailable": .temporarilyUnavailable
            case "InvalidProductIdentifier": .invalidProductIdentifier
            case "ObsoleteProduct": .obsoleteProduct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .temporarilyUnavailable: "TemporarilyUnavailable"
        case .invalidProductIdentifier: "InvalidProductIdentifier"
        case .obsoleteProduct: "ObsoleteProduct"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderItemAcknowledgement {
    public enum AcknowledgementCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case backordered
        case rejected
        case other(String)
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderItemAcknowledgement {
    public enum RejectionReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case temporarilyUnavailable
        case invalidProductIdentifier
        case obsoleteProduct
        case other(String)
    }
}
