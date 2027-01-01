public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentDetails: Hashable, Sendable, JSON.Coded {
        @Named("shippedDate")
        public var shippedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("shipmentStatus")
        public var shipmentStatus: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShipmentDetails.ShipmentStatus
        @Named("isPriorityShipment")
        public var isPriorityShipment: Bool?
        @Named("vendorOrderNumber")
        public var vendorOrderNumber: String?
        @Named("estimatedDeliveryDate")
        public var estimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            shippedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            shipmentStatus: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShipmentDetails.ShipmentStatus,
            isPriorityShipment: Bool? = nil,
            vendorOrderNumber: String? = nil,
            estimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.shippedDate = shippedDate
            self.shipmentStatus = shipmentStatus
            self.isPriorityShipment = isPriorityShipment
            self.vendorOrderNumber = vendorOrderNumber
            self.estimatedDeliveryDate = estimatedDeliveryDate
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShipmentDetails.ShipmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHIPPED": .shipped
            case "FLOOR_DENIAL": .floorDenial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shipped: "SHIPPED"
        case .floorDenial: "FLOOR_DENIAL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShipmentDetails {
    public enum ShipmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shipped
        case floorDenial
        case other(String)
    }
}
