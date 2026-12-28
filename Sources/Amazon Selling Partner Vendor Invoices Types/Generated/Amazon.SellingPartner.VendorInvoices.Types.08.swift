import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChargeDetails: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.SellingPartner.VendorInvoices.ChargeDetails.TypeValue
        @Named("chargeAmount")
        public var chargeAmount: Amazon.SellingPartner.VendorInvoices.Money
        public var description: String?
        @Named("taxDetails")
        public var taxDetails: [Amazon.SellingPartner.VendorInvoices.TaxDetails]?

        public init(
            type: Amazon.SellingPartner.VendorInvoices.ChargeDetails.TypeValue,
            chargeAmount: Amazon.SellingPartner.VendorInvoices.Money,
            description: String? = nil,
            taxDetails: [Amazon.SellingPartner.VendorInvoices.TaxDetails]? = nil
        ) {
            self.type = type
            self.chargeAmount = chargeAmount
            self.description = description
            self.taxDetails = taxDetails
        }
    }
}

extension Amazon.SellingPartner.VendorInvoices.ChargeDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Freight": .freight
            case "Packing": .packing
            case "Duty": .duty
            case "Service": .service
            case "SmallOrder": .smallOrder
            case "InsurancePlacementCost": .insurancePlacementCost
            case "InsuranceFee": .insuranceFee
            case "SpecialHandlingService": .specialHandlingService
            case "CollectionAndRecyclingService": .collectionAndRecyclingService
            case "EnvironmentalProtectionService": .environmentalProtectionService
            case "TaxCollectedAtSource": .taxCollectedAtSource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .freight: "Freight"
        case .packing: "Packing"
        case .duty: "Duty"
        case .service: "Service"
        case .smallOrder: "SmallOrder"
        case .insurancePlacementCost: "InsurancePlacementCost"
        case .insuranceFee: "InsuranceFee"
        case .specialHandlingService: "SpecialHandlingService"
        case .collectionAndRecyclingService: "CollectionAndRecyclingService"
        case .environmentalProtectionService: "EnvironmentalProtectionService"
        case .taxCollectedAtSource: "TaxCollectedAtSource"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorInvoices.ChargeDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case freight
        case packing
        case duty
        case service
        case smallOrder
        case insurancePlacementCost
        case insuranceFee
        case specialHandlingService
        case collectionAndRecyclingService
        case environmentalProtectionService
        case taxCollectedAtSource
        case other(String)
    }
}
