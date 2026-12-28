public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportDetails: Hashable, Sendable, JSON.Coded {
        @Named("methodOfPayment")
        public var methodOfPayment: Amazon.SellingPartner.VendorShipments.ImportDetails.MethodOfPayment?
        @Named("sealNumber")
        public var sealNumber: String?
        public var route: Amazon.SellingPartner.VendorShipments.Route?
        @Named("importContainers")
        public var importContainers: String?
        @Named("billableWeight")
        public var billableWeight: Amazon.SellingPartner.VendorShipments.Weight?
        @Named("estimatedShipByDate")
        public var estimatedShipByDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("handlingInstructions")
        public var handlingInstructions: Amazon.SellingPartner.VendorShipments.ImportDetails.HandlingInstructions?

        public init(
            methodOfPayment: Amazon.SellingPartner.VendorShipments.ImportDetails.MethodOfPayment? = nil,
            sealNumber: String? = nil,
            route: Amazon.SellingPartner.VendorShipments.Route? = nil,
            importContainers: String? = nil,
            billableWeight: Amazon.SellingPartner.VendorShipments.Weight? = nil,
            estimatedShipByDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            handlingInstructions: Amazon.SellingPartner.VendorShipments.ImportDetails.HandlingInstructions? = nil
        ) {
            self.methodOfPayment = methodOfPayment
            self.sealNumber = sealNumber
            self.route = route
            self.importContainers = importContainers
            self.billableWeight = billableWeight
            self.estimatedShipByDate = estimatedShipByDate
            self.handlingInstructions = handlingInstructions
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.ImportDetails.MethodOfPayment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PaidByBuyer": .paidByBuyer
            case "CollectOnDelivery": .collectOnDelivery
            case "DefinedByBuyerAndSeller": .definedByBuyerAndSeller
            case "FOBPortOfCall": .fobPortOfCall
            case "PrepaidBySeller": .prepaidBySeller
            case "PaidBySeller": .paidBySeller
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paidByBuyer: "PaidByBuyer"
        case .collectOnDelivery: "CollectOnDelivery"
        case .definedByBuyerAndSeller: "DefinedByBuyerAndSeller"
        case .fobPortOfCall: "FOBPortOfCall"
        case .prepaidBySeller: "PrepaidBySeller"
        case .paidBySeller: "PaidBySeller"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.ImportDetails.HandlingInstructions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Oversized": .oversized
            case "Fragile": .fragile
            case "Food": .food
            case "HandleWithCare": .handleWithCare
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oversized: "Oversized"
        case .fragile: "Fragile"
        case .food: "Food"
        case .handleWithCare: "HandleWithCare"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorShipments.ImportDetails {
    public enum MethodOfPayment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paidByBuyer
        case collectOnDelivery
        case definedByBuyerAndSeller
        case fobPortOfCall
        case prepaidBySeller
        case paidBySeller
        case other(String)
    }
}

extension Amazon.SellingPartner.VendorShipments.ImportDetails {
    public enum HandlingInstructions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oversized
        case fragile
        case food
        case handleWithCare
        case other(String)
    }
}
