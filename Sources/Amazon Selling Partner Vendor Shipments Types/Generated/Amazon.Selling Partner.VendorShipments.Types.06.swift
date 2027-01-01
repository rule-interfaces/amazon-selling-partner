import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransportationDetailsForShipmentConfirmation: Hashable, Sendable, JSON.Coded {
        @Named("carrierScac")
        public var carrierScac: String?
        @Named("carrierShipmentReferenceNumber")
        public var carrierShipmentReferenceNumber: String?
        @Named("transportationMode")
        public var transportationMode: Amazon.`Selling Partner`.VendorShipments.TransportationDetailsForShipmentConfirmation.TransportationMode?
        @Named("billOfLadingNumber")
        public var billOfLadingNumber: String?

        public init(
            carrierScac: String? = nil,
            carrierShipmentReferenceNumber: String? = nil,
            transportationMode: Amazon.`Selling Partner`.VendorShipments.TransportationDetailsForShipmentConfirmation.TransportationMode? = nil,
            billOfLadingNumber: String? = nil
        ) {
            self.carrierScac = carrierScac
            self.carrierShipmentReferenceNumber = carrierShipmentReferenceNumber
            self.transportationMode = transportationMode
            self.billOfLadingNumber = billOfLadingNumber
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.TransportationDetailsForShipmentConfirmation.TransportationMode {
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

extension Amazon.`Selling Partner`.VendorShipments.TransportationDetailsForShipmentConfirmation {
    public enum TransportationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case road
        case air
        case ocean
        case other(String)
    }
}
