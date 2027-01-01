public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentConfirmation: Hashable, Sendable, JSON.Coded {
        @Named("shipmentIdentifier")
        public var shipmentIdentifier: String
        @Named("shipmentConfirmationType")
        public var shipmentConfirmationType: Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation.ShipmentConfirmationType
        @Named("shipmentConfirmationDate")
        public var shipmentConfirmationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorShipments.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorShipments.PartyIdentification
        @Named("shipToParty")
        public var shipToParty: Amazon.`Selling Partner`.VendorShipments.PartyIdentification
        @Named("shippedItems")
        public var shippedItems: [Amazon.`Selling Partner`.VendorShipments.Item]
        @Named("shipmentType")
        public var shipmentType: Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation.ShipmentType?
        @Named("shipmentStructure")
        public var shipmentStructure: Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation.ShipmentStructure?
        @Named("transportationDetails")
        public var transportationDetails: Amazon.`Selling Partner`.VendorShipments.TransportationDetailsForShipmentConfirmation?
        @Named("amazonReferenceNumber")
        public var amazonReferenceNumber: String?
        @Named("shippedDate")
        public var shippedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("estimatedDeliveryDate")
        public var estimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipmentMeasurements")
        public var shipmentMeasurements: Amazon.`Selling Partner`.VendorShipments.ShipmentMeasurements?
        @Named("importDetails")
        public var importDetails: Amazon.`Selling Partner`.VendorShipments.ImportDetails?
        public var cartons: [Amazon.`Selling Partner`.VendorShipments.Carton]?
        public var pallets: [Amazon.`Selling Partner`.VendorShipments.Pallet]?

        @inline(never)
        public init(
            shipmentIdentifier: String,
            shipmentConfirmationType: Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation.ShipmentConfirmationType,
            shipmentConfirmationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sellingParty: Amazon.`Selling Partner`.VendorShipments.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorShipments.PartyIdentification,
            shipToParty: Amazon.`Selling Partner`.VendorShipments.PartyIdentification,
            shippedItems: [Amazon.`Selling Partner`.VendorShipments.Item],
            shipmentType: Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation.ShipmentType? = nil,
            shipmentStructure: Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation.ShipmentStructure? = nil,
            transportationDetails: Amazon.`Selling Partner`.VendorShipments.TransportationDetailsForShipmentConfirmation? = nil,
            amazonReferenceNumber: String? = nil,
            shippedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            estimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentMeasurements: Amazon.`Selling Partner`.VendorShipments.ShipmentMeasurements? = nil,
            importDetails: Amazon.`Selling Partner`.VendorShipments.ImportDetails? = nil,
            cartons: [Amazon.`Selling Partner`.VendorShipments.Carton]? = nil,
            pallets: [Amazon.`Selling Partner`.VendorShipments.Pallet]? = nil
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

extension Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation.ShipmentConfirmationType {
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

extension Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation.ShipmentType {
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

extension Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation.ShipmentStructure {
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

extension Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation {
    public enum ShipmentConfirmationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case original
        case replace
        case other(String)
    }
}

extension Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation {
    public enum ShipmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case truckLoad
        case lessThanTruckLoad
        case smallParcel
        case other(String)
    }
}

extension Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation {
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
