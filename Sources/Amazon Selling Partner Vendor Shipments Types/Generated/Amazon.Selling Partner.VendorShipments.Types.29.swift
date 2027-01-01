import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemDetails: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String?
        @Named("lotNumber")
        public var lotNumber: String?
        @Named("lotNumberSourceReference")
        public var lotNumberSourceReference: String?
        @Named("lotNumberSourceType")
        public var lotNumberSourceType: Amazon.`Selling Partner`.VendorShipments.ItemDetails.LotNumberSourceType?
        @Named("countryOfOrigin")
        public var countryOfOrigin: String?
        @Named("regulationReferences")
        public var regulationReferences: Amazon.`Selling Partner`.VendorShipments.RegulationReferences?
        public var expiry: Amazon.`Selling Partner`.VendorShipments.Expiry?
        @Named("maximumRetailPrice")
        public var maximumRetailPrice: Amazon.`Selling Partner`.VendorShipments.Money?
        @Named("handlingCode")
        public var handlingCode: Amazon.`Selling Partner`.VendorShipments.ItemDetails.HandlingCode?

        public init(
            purchaseOrderNumber: String? = nil,
            lotNumber: String? = nil,
            lotNumberSourceReference: String? = nil,
            lotNumberSourceType: Amazon.`Selling Partner`.VendorShipments.ItemDetails.LotNumberSourceType? = nil,
            countryOfOrigin: String? = nil,
            regulationReferences: Amazon.`Selling Partner`.VendorShipments.RegulationReferences? = nil,
            expiry: Amazon.`Selling Partner`.VendorShipments.Expiry? = nil,
            maximumRetailPrice: Amazon.`Selling Partner`.VendorShipments.Money? = nil,
            handlingCode: Amazon.`Selling Partner`.VendorShipments.ItemDetails.HandlingCode? = nil
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.lotNumber = lotNumber
            self.lotNumberSourceReference = lotNumberSourceReference
            self.lotNumberSourceType = lotNumberSourceType
            self.countryOfOrigin = countryOfOrigin
            self.regulationReferences = regulationReferences
            self.expiry = expiry
            self.maximumRetailPrice = maximumRetailPrice
            self.handlingCode = handlingCode
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.ItemDetails.LotNumberSourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLN": .gln
            case "FFRN": .ffrn
            case "USDA_E": .usdaE
            case "URL": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gln: "GLN"
        case .ffrn: "FFRN"
        case .usdaE: "USDA_E"
        case .url: "URL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.ItemDetails.HandlingCode {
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

extension Amazon.`Selling Partner`.VendorShipments.ItemDetails {
    public enum LotNumberSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gln
        case ffrn
        case usdaE
        case url
        case other(String)
    }
}

extension Amazon.`Selling Partner`.VendorShipments.ItemDetails {
    public enum HandlingCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oversized
        case fragile
        case food
        case handleWithCare
        case other(String)
    }
}
