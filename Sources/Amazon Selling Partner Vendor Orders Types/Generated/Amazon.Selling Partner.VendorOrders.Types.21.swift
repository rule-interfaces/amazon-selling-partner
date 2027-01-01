import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportDetails: Hashable, Sendable, JSON.Coded {
        @Named("methodOfPayment")
        public var methodOfPayment: Amazon.`Selling Partner`.VendorOrders.ImportDetails.MethodOfPayment?
        @Named("internationalCommercialTerms")
        public var internationalCommercialTerms: Amazon.`Selling Partner`.VendorOrders.ImportDetails.InternationalCommercialTerms?
        @Named("portOfDelivery")
        public var portOfDelivery: String?
        @Named("importContainers")
        public var importContainers: String?
        @Named("shippingInstructions")
        public var shippingInstructions: String?

        public init(
            methodOfPayment: Amazon.`Selling Partner`.VendorOrders.ImportDetails.MethodOfPayment? = nil,
            internationalCommercialTerms: Amazon.`Selling Partner`.VendorOrders.ImportDetails.InternationalCommercialTerms? = nil,
            portOfDelivery: String? = nil,
            importContainers: String? = nil,
            shippingInstructions: String? = nil
        ) {
            self.methodOfPayment = methodOfPayment
            self.internationalCommercialTerms = internationalCommercialTerms
            self.portOfDelivery = portOfDelivery
            self.importContainers = importContainers
            self.shippingInstructions = shippingInstructions
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.ImportDetails.MethodOfPayment {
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

extension Amazon.`Selling Partner`.VendorOrders.ImportDetails.InternationalCommercialTerms {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ExWorks": .exWorks
            case "FreeCarrier": .freeCarrier
            case "FreeOnBoard": .freeOnBoard
            case "FreeAlongSideShip": .freeAlongSideShip
            case "CarriagePaidTo": .carriagePaidTo
            case "CostAndFreight": .costAndFreight
            case "CarriageAndInsurancePaidTo": .carriageAndInsurancePaidTo
            case "CostInsuranceAndFreight": .costInsuranceAndFreight
            case "DeliveredAtTerminal": .deliveredAtTerminal
            case "DeliveredAtPlace": .deliveredAtPlace
            case "DeliverDutyPaid": .deliverDutyPaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exWorks: "ExWorks"
        case .freeCarrier: "FreeCarrier"
        case .freeOnBoard: "FreeOnBoard"
        case .freeAlongSideShip: "FreeAlongSideShip"
        case .carriagePaidTo: "CarriagePaidTo"
        case .costAndFreight: "CostAndFreight"
        case .carriageAndInsurancePaidTo: "CarriageAndInsurancePaidTo"
        case .costInsuranceAndFreight: "CostInsuranceAndFreight"
        case .deliveredAtTerminal: "DeliveredAtTerminal"
        case .deliveredAtPlace: "DeliveredAtPlace"
        case .deliverDutyPaid: "DeliverDutyPaid"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.ImportDetails {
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

extension Amazon.`Selling Partner`.VendorOrders.ImportDetails {
    public enum InternationalCommercialTerms: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exWorks
        case freeCarrier
        case freeOnBoard
        case freeAlongSideShip
        case carriagePaidTo
        case costAndFreight
        case carriageAndInsurancePaidTo
        case costInsuranceAndFreight
        case deliveredAtTerminal
        case deliveredAtPlace
        case deliverDutyPaid
        case other(String)
    }
}
