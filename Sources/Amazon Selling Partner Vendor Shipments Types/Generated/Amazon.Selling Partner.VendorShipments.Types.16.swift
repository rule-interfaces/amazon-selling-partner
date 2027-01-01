public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentStatusDetails: Hashable, Sendable, JSON.Coded {
        @Named("shipmentStatus")
        public var shipmentStatus: Amazon.`Selling Partner`.VendorShipments.ShipmentStatusDetails.ShipmentStatus?
        @Named("shipmentStatusDate")
        public var shipmentStatusDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(shipmentStatus: Amazon.`Selling Partner`.VendorShipments.ShipmentStatusDetails.ShipmentStatus? = nil, shipmentStatusDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.shipmentStatus = shipmentStatus
            self.shipmentStatusDate = shipmentStatusDate
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.ShipmentStatusDetails.ShipmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Created": .created
            case "TransportationRequested": .transportationRequested
            case "CarrierAssigned": .carrierAssigned
            case "Shipped": .shipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "Created"
        case .transportationRequested: "TransportationRequested"
        case .carrierAssigned: "CarrierAssigned"
        case .shipped: "Shipped"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.ShipmentStatusDetails {
    public enum ShipmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case transportationRequested
        case carrierAssigned
        case shipped
        case other(String)
    }
}
