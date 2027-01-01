public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundShipmentSummary: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("shipmentId")
        public var shipmentId: String
        @Named("shipmentStatus")
        public var shipmentStatus: Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipmentSummary.ShipmentStatus
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("externalReferenceId")
        public var externalReferenceId: String?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            orderId: String,
            shipmentId: String,
            shipmentStatus: Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipmentSummary.ShipmentStatus,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            externalReferenceId: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.orderId = orderId
            self.shipmentId = shipmentId
            self.shipmentStatus = shipmentStatus
            self.createdAt = createdAt
            self.externalReferenceId = externalReferenceId
            self.updatedAt = updatedAt
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipmentSummary.ShipmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED": .created
            case "SHIPPED": .shipped
            case "IN_TRANSIT": .inTransit
            case "RECEIVING": .receiving
            case "DELIVERED": .delivered
            case "CLOSED": .closed
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "CREATED"
        case .shipped: "SHIPPED"
        case .inTransit: "IN_TRANSIT"
        case .receiving: "RECEIVING"
        case .delivered: "DELIVERED"
        case .closed: "CLOSED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipmentSummary {
    public enum ShipmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case shipped
        case inTransit
        case receiving
        case delivered
        case closed
        case cancelled
        case other(String)
    }
}
