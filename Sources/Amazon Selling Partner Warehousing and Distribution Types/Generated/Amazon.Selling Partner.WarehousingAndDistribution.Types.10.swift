public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundShipment: Hashable, Sendable, JSON.Coded {
        @Named("destinationAddress")
        public var destinationAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address
        @Named("orderId")
        public var orderId: String
        @Named("originAddress")
        public var originAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address
        @Named("shipmentContainerQuantities")
        public var shipmentContainerQuantities: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]
        @Named("shipmentId")
        public var shipmentId: String
        @Named("shipmentStatus")
        public var shipmentStatus: Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipment.ShipmentStatus
        @Named("carrierCode")
        public var carrierCode: Amazon.`Selling Partner`.WarehousingAndDistribution.CarrierCode?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("externalReferenceId")
        public var externalReferenceId: String?
        @Named("receivedQuantity")
        public var receivedQuantity: [Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryQuantity]?
        @Named("shipBy")
        public var shipBy: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipmentSkuQuantities")
        public var shipmentSkuQuantities: [Amazon.`Selling Partner`.WarehousingAndDistribution.SkuQuantity]?
        @Named("destinationRegion")
        public var destinationRegion: String?
        @Named("trackingId")
        public var trackingId: String?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("warehouseReferenceId")
        public var warehouseReferenceId: String?

        @inline(never)
        public init(
            destinationAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address,
            orderId: String,
            originAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address,
            shipmentContainerQuantities: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity],
            shipmentId: String,
            shipmentStatus: Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipment.ShipmentStatus,
            carrierCode: Amazon.`Selling Partner`.WarehousingAndDistribution.CarrierCode? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            externalReferenceId: String? = nil,
            receivedQuantity: [Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryQuantity]? = nil,
            shipBy: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentSkuQuantities: [Amazon.`Selling Partner`.WarehousingAndDistribution.SkuQuantity]? = nil,
            destinationRegion: String? = nil,
            trackingId: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            warehouseReferenceId: String? = nil
        ) {
            self.destinationAddress = destinationAddress
            self.orderId = orderId
            self.originAddress = originAddress
            self.shipmentContainerQuantities = shipmentContainerQuantities
            self.shipmentId = shipmentId
            self.shipmentStatus = shipmentStatus
            self.carrierCode = carrierCode
            self.createdAt = createdAt
            self.externalReferenceId = externalReferenceId
            self.receivedQuantity = receivedQuantity
            self.shipBy = shipBy
            self.shipmentSkuQuantities = shipmentSkuQuantities
            self.destinationRegion = destinationRegion
            self.trackingId = trackingId
            self.updatedAt = updatedAt
            self.warehouseReferenceId = warehouseReferenceId
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipment.ShipmentStatus {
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

extension Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipment {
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
