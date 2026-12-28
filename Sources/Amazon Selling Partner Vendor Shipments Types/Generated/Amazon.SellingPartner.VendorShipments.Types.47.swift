import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentInformation: Hashable, Sendable, JSON.Coded {
        @Named("vendorDetails")
        public var vendorDetails: Amazon.SellingPartner.VendorShipments.VendorDetails?
        @Named("buyerReferenceNumber")
        public var buyerReferenceNumber: String?
        @Named("shipToParty")
        public var shipToParty: Amazon.SellingPartner.VendorShipments.PartyIdentification?
        @Named("shipFromParty")
        public var shipFromParty: Amazon.SellingPartner.VendorShipments.PartyIdentification?
        @Named("warehouseId")
        public var warehouseId: String?
        @Named("masterTrackingId")
        public var masterTrackingId: String?
        @Named("totalLabelCount")
        public var totalLabelCount: Int64?
        @Named("shipMode")
        public var shipMode: Amazon.SellingPartner.VendorShipments.ShipmentInformation.ShipMode?

        @inline(never)
        public init(
            vendorDetails: Amazon.SellingPartner.VendorShipments.VendorDetails? = nil,
            buyerReferenceNumber: String? = nil,
            shipToParty: Amazon.SellingPartner.VendorShipments.PartyIdentification? = nil,
            shipFromParty: Amazon.SellingPartner.VendorShipments.PartyIdentification? = nil,
            warehouseId: String? = nil,
            masterTrackingId: String? = nil,
            totalLabelCount: Int64? = nil,
            shipMode: Amazon.SellingPartner.VendorShipments.ShipmentInformation.ShipMode? = nil
        ) {
            self.vendorDetails = vendorDetails
            self.buyerReferenceNumber = buyerReferenceNumber
            self.shipToParty = shipToParty
            self.shipFromParty = shipFromParty
            self.warehouseId = warehouseId
            self.masterTrackingId = masterTrackingId
            self.totalLabelCount = totalLabelCount
            self.shipMode = shipMode
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.ShipmentInformation.ShipMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SmallParcel": .smallParcel
            case "LTL": .ltl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .smallParcel: "SmallParcel"
        case .ltl: "LTL"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.ShipmentInformation {
    public enum ShipMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case smallParcel
        case ltl
        case other(String)
    }
}
