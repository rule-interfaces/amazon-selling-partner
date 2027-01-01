public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundShipment: Hashable, Sendable, JSON.Coded {
        @Named("destinationAddress")
        public var destinationAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address
        @Named("orderId")
        public var orderId: String
        @Named("originAddress")
        public var originAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address
        @Named("shipmentId")
        public var shipmentId: String
        @Named("shipmentStatus")
        public var shipmentStatus: Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundShipment.ShipmentStatus
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipmentPackageQuantities")
        public var shipmentPackageQuantities: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]?
        @Named("shipmentProductQuantities")
        public var shipmentProductQuantities: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            destinationAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address,
            orderId: String,
            originAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address,
            shipmentId: String,
            shipmentStatus: Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundShipment.ShipmentStatus,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentPackageQuantities: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
            shipmentProductQuantities: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.destinationAddress = destinationAddress
            self.orderId = orderId
            self.originAddress = originAddress
            self.shipmentId = shipmentId
            self.shipmentStatus = shipmentStatus
            self.createdAt = createdAt
            self.shipmentPackageQuantities = shipmentPackageQuantities
            self.shipmentProductQuantities = shipmentProductQuantities
            self.updatedAt = updatedAt
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundShipment.ShipmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED": .created
            case "IN_TRANSIT": .inTransit
            case "DELIVERED": .delivered
            case "RECEIVING": .receiving
            case "RECEIVED": .received
            case "CLOSED": .closed
            case "CANCELLED": .cancelled
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "CREATED"
        case .inTransit: "IN_TRANSIT"
        case .delivered: "DELIVERED"
        case .receiving: "RECEIVING"
        case .received: "RECEIVED"
        case .closed: "CLOSED"
        case .cancelled: "CANCELLED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundShipment {
    public enum ShipmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case inTransit
        case delivered
        case receiving
        case received
        case closed
        case cancelled
        case failed
        case other(String)
    }
}
