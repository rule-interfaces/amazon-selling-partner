public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipment: Hashable, Sendable, JSON.Coded {
        @Named("vendorShipmentIdentifier")
        public var vendorShipmentIdentifier: String
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorShipments.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.SellingPartner.VendorShipments.PartyIdentification
        @Named("shipToParty")
        public var shipToParty: Amazon.SellingPartner.VendorShipments.PartyIdentification
        @Named("transactionType")
        public var transactionType: Amazon.SellingPartner.VendorShipments.Shipment.TransactionType?
        @Named("buyerReferenceNumber")
        public var buyerReferenceNumber: String?
        @Named("transactionDate")
        public var transactionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("currentShipmentStatus")
        public var currentShipmentStatus: Amazon.SellingPartner.VendorShipments.Shipment.CurrentShipmentStatus?
        @Named("currentshipmentStatusDate")
        public var currentshipmentStatusDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipmentStatusDetails")
        public var shipmentStatusDetails: [Amazon.SellingPartner.VendorShipments.ShipmentStatusDetails]?
        @Named("shipmentCreateDate")
        public var shipmentCreateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipmentConfirmDate")
        public var shipmentConfirmDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("packageLabelCreateDate")
        public var packageLabelCreateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipmentFreightTerm")
        public var shipmentFreightTerm: Amazon.SellingPartner.VendorShipments.Shipment.ShipmentFreightTerm?
        @Named("shipmentMeasurements")
        public var shipmentMeasurements: Amazon.SellingPartner.VendorShipments.TransportShipmentMeasurements?
        @Named("collectFreightPickupDetails")
        public var collectFreightPickupDetails: Amazon.SellingPartner.VendorShipments.CollectFreightPickupDetails?
        @Named("purchaseOrders")
        public var purchaseOrders: [Amazon.SellingPartner.VendorShipments.PurchaseOrders]?
        @Named("importDetails")
        public var importDetails: Amazon.SellingPartner.VendorShipments.ImportDetails?
        public var containers: [Amazon.SellingPartner.VendorShipments.Containers]?
        @Named("transportationDetails")
        public var transportationDetails: Amazon.SellingPartner.VendorShipments.TransportationDetails?

        @inline(never)
        public init(
            vendorShipmentIdentifier: String,
            sellingParty: Amazon.SellingPartner.VendorShipments.PartyIdentification,
            shipFromParty: Amazon.SellingPartner.VendorShipments.PartyIdentification,
            shipToParty: Amazon.SellingPartner.VendorShipments.PartyIdentification,
            transactionType: Amazon.SellingPartner.VendorShipments.Shipment.TransactionType? = nil,
            buyerReferenceNumber: String? = nil,
            transactionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentShipmentStatus: Amazon.SellingPartner.VendorShipments.Shipment.CurrentShipmentStatus? = nil,
            currentshipmentStatusDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentStatusDetails: [Amazon.SellingPartner.VendorShipments.ShipmentStatusDetails]? = nil,
            shipmentCreateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentConfirmDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            packageLabelCreateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentFreightTerm: Amazon.SellingPartner.VendorShipments.Shipment.ShipmentFreightTerm? = nil,
            shipmentMeasurements: Amazon.SellingPartner.VendorShipments.TransportShipmentMeasurements? = nil,
            collectFreightPickupDetails: Amazon.SellingPartner.VendorShipments.CollectFreightPickupDetails? = nil,
            purchaseOrders: [Amazon.SellingPartner.VendorShipments.PurchaseOrders]? = nil,
            importDetails: Amazon.SellingPartner.VendorShipments.ImportDetails? = nil,
            containers: [Amazon.SellingPartner.VendorShipments.Containers]? = nil,
            transportationDetails: Amazon.SellingPartner.VendorShipments.TransportationDetails? = nil
        ) {
            self.vendorShipmentIdentifier = vendorShipmentIdentifier
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.shipToParty = shipToParty
            self.transactionType = transactionType
            self.buyerReferenceNumber = buyerReferenceNumber
            self.transactionDate = transactionDate
            self.currentShipmentStatus = currentShipmentStatus
            self.currentshipmentStatusDate = currentshipmentStatusDate
            self.shipmentStatusDetails = shipmentStatusDetails
            self.shipmentCreateDate = shipmentCreateDate
            self.shipmentConfirmDate = shipmentConfirmDate
            self.packageLabelCreateDate = packageLabelCreateDate
            self.shipmentFreightTerm = shipmentFreightTerm
            self.shipmentMeasurements = shipmentMeasurements
            self.collectFreightPickupDetails = collectFreightPickupDetails
            self.purchaseOrders = purchaseOrders
            self.importDetails = importDetails
            self.containers = containers
            self.transportationDetails = transportationDetails
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.Shipment.TransactionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "New": .new
            case "Cancel": .cancel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "New"
        case .cancel: "Cancel"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.Shipment.CurrentShipmentStatus {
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

extension Amazon.SellingPartner.VendorShipments.Shipment.ShipmentFreightTerm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Collect": .collect
            case "Prepaid": .prepaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .collect: "Collect"
        case .prepaid: "Prepaid"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.Shipment {
    public enum TransactionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case cancel
        case other(String)
    }
}

extension Amazon.SellingPartner.VendorShipments.Shipment {
    public enum CurrentShipmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case transportationRequested
        case carrierAssigned
        case shipped
        case other(String)
    }
}

extension Amazon.SellingPartner.VendorShipments.Shipment {
    public enum ShipmentFreightTerm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case collect
        case prepaid
        case other(String)
    }
}
