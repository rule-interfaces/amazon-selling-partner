import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemContext: Hashable, Sendable, JSON.Coded {
        @Named("lineItemType")
        public var lineItemType: Amazon.SellingPartner.FinancesInvoices.LineItemContext.LineItemType
        @Named("itemIdentifiers")
        public var itemIdentifiers: [Amazon.SellingPartner.FinancesInvoices.ItemIdentifier]?
        @Named("itemDescription")
        public var itemDescription: String?
        @Named("serviceChargeType")
        public var serviceChargeType: Amazon.SellingPartner.FinancesInvoices.LineItemContext.ServiceChargeType?
        @Named("serviceChargePeriod")
        public var serviceChargePeriod: Amazon.SellingPartner.FinancesInvoices.ServiceChargePeriod?
        @Named("matchingContext")
        public var matchingContext: Amazon.SellingPartner.FinancesInvoices.MatchingContext?

        public init(
            lineItemType: Amazon.SellingPartner.FinancesInvoices.LineItemContext.LineItemType,
            itemIdentifiers: [Amazon.SellingPartner.FinancesInvoices.ItemIdentifier]? = nil,
            itemDescription: String? = nil,
            serviceChargeType: Amazon.SellingPartner.FinancesInvoices.LineItemContext.ServiceChargeType? = nil,
            serviceChargePeriod: Amazon.SellingPartner.FinancesInvoices.ServiceChargePeriod? = nil,
            matchingContext: Amazon.SellingPartner.FinancesInvoices.MatchingContext? = nil
        ) {
            self.lineItemType = lineItemType
            self.itemIdentifiers = itemIdentifiers
            self.itemDescription = itemDescription
            self.serviceChargeType = serviceChargeType
            self.serviceChargePeriod = serviceChargePeriod
            self.matchingContext = matchingContext
        }
    }
}

extension Amazon.SellingPartner.FinancesInvoices.LineItemContext.LineItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOODS": .goods
            case "SERVICES": .services
            case "OTHERS": .others
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .goods: "GOODS"
        case .services: "SERVICES"
        case .others: "OTHERS"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.FinancesInvoices.LineItemContext.ServiceChargeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAMAGE_ALLOWANCE": .damageAllowance
            case "PRICE_PROTECTION": .priceProtection
            case "FBA_INVENTORY_STORAGE_FEE": .fbaInventoryStorageFee
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .damageAllowance: "DAMAGE_ALLOWANCE"
        case .priceProtection: "PRICE_PROTECTION"
        case .fbaInventoryStorageFee: "FBA_INVENTORY_STORAGE_FEE"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Amazon.SellingPartner.FinancesInvoices.LineItemContext {
    public enum LineItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case goods
        case services
        case others
        case other(String)
    }
}

extension Amazon.SellingPartner.FinancesInvoices.LineItemContext {
    public enum ServiceChargeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case damageAllowance
        case priceProtection
        case fbaInventoryStorageFee
        case other
        case otherValue(String)
    }
}
