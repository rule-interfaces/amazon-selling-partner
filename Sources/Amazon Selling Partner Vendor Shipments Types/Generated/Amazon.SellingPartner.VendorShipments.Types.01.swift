public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentConfirmation: Hashable, Sendable, JSON.Coded {
        @Named("shipmentIdentifier")
        public var shipmentIdentifier: String
        @Named("shipmentConfirmationType")
        public var shipmentConfirmationType: Amazon.SellingPartner.VendorShipments.ShipmentConfirmation.ShipmentConfirmationType
        @Named("shipmentConfirmationDate")
        public var shipmentConfirmationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorShipments.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.SellingPartner.VendorShipments.PartyIdentification
        @Named("shipToParty")
        public var shipToParty: Amazon.SellingPartner.VendorShipments.PartyIdentification
        @Named("shippedItems")
        public var shippedItems: [Amazon.SellingPartner.VendorShipments.Item]
        @Named("shipmentType")
        public var shipmentType: Amazon.SellingPartner.VendorShipments.ShipmentConfirmation.ShipmentType?
        @Named("shipmentStructure")
        public var shipmentStructure: Amazon.SellingPartner.VendorShipments.ShipmentConfirmation.ShipmentStructure?
        @Named("transportationDetails")
        public var transportationDetails: Amazon.SellingPartner.VendorShipments.TransportationDetailsForShipmentConfirmation?
        @Named("amazonReferenceNumber")
        public var amazonReferenceNumber: String?
        @Named("shippedDate")
        public var shippedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("estimatedDeliveryDate")
        public var estimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipmentMeasurements")
        public var shipmentMeasurements: Amazon.SellingPartner.VendorShipments.ShipmentMeasurements?
        @Named("importDetails")
        public var importDetails: Amazon.SellingPartner.VendorShipments.ImportDetails?
        public var cartons: [Amazon.SellingPartner.VendorShipments.Carton]?
        public var pallets: [Amazon.SellingPartner.VendorShipments.Pallet]?

        @inline(never)
        public init(
            shipmentIdentifier: String,
            shipmentConfirmationType: Amazon.SellingPartner.VendorShipments.ShipmentConfirmation.ShipmentConfirmationType,
            shipmentConfirmationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sellingParty: Amazon.SellingPartner.VendorShipments.PartyIdentification,
            shipFromParty: Amazon.SellingPartner.VendorShipments.PartyIdentification,
            shipToParty: Amazon.SellingPartner.VendorShipments.PartyIdentification,
            shippedItems: [Amazon.SellingPartner.VendorShipments.Item],
            shipmentType: Amazon.SellingPartner.VendorShipments.ShipmentConfirmation.ShipmentType? = nil,
            shipmentStructure: Amazon.SellingPartner.VendorShipments.ShipmentConfirmation.ShipmentStructure? = nil,
            transportationDetails: Amazon.SellingPartner.VendorShipments.TransportationDetailsForShipmentConfirmation? = nil,
            amazonReferenceNumber: String? = nil,
            shippedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            estimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentMeasurements: Amazon.SellingPartner.VendorShipments.ShipmentMeasurements? = nil,
            importDetails: Amazon.SellingPartner.VendorShipments.ImportDetails? = nil,
            cartons: [Amazon.SellingPartner.VendorShipments.Carton]? = nil,
            pallets: [Amazon.SellingPartner.VendorShipments.Pallet]? = nil
        ) {
            self.shipmentIdentifier = shipmentIdentifier
            self.shipmentConfirmationType = shipmentConfirmationType
            self.shipmentConfirmationDate = shipmentConfirmationDate
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.shipToParty = shipToParty
            self.shippedItems = shippedItems
            self.shipmentType = shipmentType
            self.shipmentStructure = shipmentStructure
            self.transportationDetails = transportationDetails
            self.amazonReferenceNumber = amazonReferenceNumber
            self.shippedDate = shippedDate
            self.estimatedDeliveryDate = estimatedDeliveryDate
            self.shipmentMeasurements = shipmentMeasurements
            self.importDetails = importDetails
            self.cartons = cartons
            self.pallets = pallets
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.ShipmentConfirmation.ShipmentConfirmationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Original": .original
            case "Replace": .replace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .original: "Original"
        case .replace: "Replace"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.ShipmentConfirmation.ShipmentType {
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

extension Amazon.SellingPartner.VendorShipments.ShipmentConfirmation.ShipmentStructure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PalletizedAssortmentCase": .palletizedAssortmentCase
            case "LooseAssortmentCase": .looseAssortmentCase
            case "PalletOfItems": .palletOfItems
            case "PalletizedStandardCase": .palletizedStandardCase
            case "LooseStandardCase": .looseStandardCase
            case "MasterPallet": .masterPallet
            case "MasterCase": .masterCase
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .palletizedAssortmentCase: "PalletizedAssortmentCase"
        case .looseAssortmentCase: "LooseAssortmentCase"
        case .palletOfItems: "PalletOfItems"
        case .palletizedStandardCase: "PalletizedStandardCase"
        case .looseStandardCase: "LooseStandardCase"
        case .masterPallet: "MasterPallet"
        case .masterCase: "MasterCase"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.ShipmentConfirmation {
    public enum ShipmentConfirmationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case original
        case replace
        case other(String)
    }
}

extension Amazon.SellingPartner.VendorShipments.ShipmentConfirmation {
    public enum ShipmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case truckLoad
        case lessThanTruckLoad
        case smallParcel
        case other(String)
    }
}

extension Amazon.SellingPartner.VendorShipments.ShipmentConfirmation {
    public enum ShipmentStructure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case palletizedAssortmentCase
        case looseAssortmentCase
        case palletOfItems
        case palletizedStandardCase
        case looseStandardCase
        case masterPallet
        case masterCase
        case other(String)
    }
}
