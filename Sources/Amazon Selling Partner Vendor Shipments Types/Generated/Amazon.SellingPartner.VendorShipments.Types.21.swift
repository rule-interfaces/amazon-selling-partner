public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransportationDetails: Hashable, Sendable, JSON.Coded {
        @Named("shipMode")
        public var shipMode: Amazon.SellingPartner.VendorShipments.TransportationDetails.ShipMode?
        @Named("transportationMode")
        public var transportationMode: Amazon.SellingPartner.VendorShipments.TransportationDetails.TransportationMode?
        @Named("shippedDate")
        public var shippedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("estimatedDeliveryDate")
        public var estimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipmentDeliveryDate")
        public var shipmentDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("carrierDetails")
        public var carrierDetails: Amazon.SellingPartner.VendorShipments.CarrierDetails?
        @Named("billOfLadingNumber")
        public var billOfLadingNumber: String?

        public init(
            shipMode: Amazon.SellingPartner.VendorShipments.TransportationDetails.ShipMode? = nil,
            transportationMode: Amazon.SellingPartner.VendorShipments.TransportationDetails.TransportationMode? = nil,
            shippedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            estimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            carrierDetails: Amazon.SellingPartner.VendorShipments.CarrierDetails? = nil,
            billOfLadingNumber: String? = nil
        ) {
            self.shipMode = shipMode
            self.transportationMode = transportationMode
            self.shippedDate = shippedDate
            self.estimatedDeliveryDate = estimatedDeliveryDate
            self.shipmentDeliveryDate = shipmentDeliveryDate
            self.carrierDetails = carrierDetails
            self.billOfLadingNumber = billOfLadingNumber
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.TransportationDetails.ShipMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TruckLoad": .truckLoad
            case "LessThanTruckLoad": .lessThanTruckLoad
            case "SmallParcel": .smallParcel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .truckLoad: "TruckLoad"
        case .lessThanTruckLoad: "LessThanTruckLoad"
        case .smallParcel: "SmallParcel"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.TransportationDetails.TransportationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Road": .road
            case "Air": .air
            case "Ocean": .ocean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .road: "Road"
        case .air: "Air"
        case .ocean: "Ocean"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.TransportationDetails {
    public enum ShipMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case truckLoad
        case lessThanTruckLoad
        case smallParcel
        case other(String)
    }
}

extension Amazon.SellingPartner.VendorShipments.TransportationDetails {
    public enum TransportationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case road
        case air
        case ocean
        case other(String)
    }
}
