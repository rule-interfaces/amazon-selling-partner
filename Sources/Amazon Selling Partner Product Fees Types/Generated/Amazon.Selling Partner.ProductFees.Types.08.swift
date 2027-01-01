import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeesEstimateIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("MarketplaceId")
        public var marketplaceId: String?
        @Named("SellerId")
        public var sellerId: String?
        @Named("IdType")
        public var idType: Amazon.`Selling Partner`.ProductFees.FeesEstimateIdentifier.IdType?
        @Named("IdValue")
        public var idValue: String?
        @Named("IsAmazonFulfilled")
        public var isAmazonFulfilled: Bool?
        @Named("PriceToEstimateFees")
        public var priceToEstimateFees: Amazon.`Selling Partner`.ProductFees.PriceToEstimateFees?
        @Named("SellerInputIdentifier")
        public var sellerInputIdentifier: String?
        @Named("OptionalFulfillmentProgram")
        public var optionalFulfillmentProgram: Amazon.`Selling Partner`.ProductFees.FeesEstimateIdentifier.OptionalFulfillmentProgram?

        public init(
            marketplaceId: String? = nil,
            sellerId: String? = nil,
            idType: Amazon.`Selling Partner`.ProductFees.FeesEstimateIdentifier.IdType? = nil,
            idValue: String? = nil,
            isAmazonFulfilled: Bool? = nil,
            priceToEstimateFees: Amazon.`Selling Partner`.ProductFees.PriceToEstimateFees? = nil,
            sellerInputIdentifier: String? = nil,
            optionalFulfillmentProgram: Amazon.`Selling Partner`.ProductFees.FeesEstimateIdentifier.OptionalFulfillmentProgram? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.sellerId = sellerId
            self.idType = idType
            self.idValue = idValue
            self.isAmazonFulfilled = isAmazonFulfilled
            self.priceToEstimateFees = priceToEstimateFees
            self.sellerInputIdentifier = sellerInputIdentifier
            self.optionalFulfillmentProgram = optionalFulfillmentProgram
        }
    }
}

extension Amazon.`Selling Partner`.ProductFees.FeesEstimateIdentifier.IdType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASIN": .asin
            case "SellerSKU": .sellerSku
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asin: "ASIN"
        case .sellerSku: "SellerSKU"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductFees.FeesEstimateIdentifier.OptionalFulfillmentProgram {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FBA_CORE": .fbaCore
            case "FBA_SNL": .fbaSnl
            case "FBA_EFN": .fbaEfn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fbaCore: "FBA_CORE"
        case .fbaSnl: "FBA_SNL"
        case .fbaEfn: "FBA_EFN"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductFees.FeesEstimateIdentifier {
    public enum IdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asin
        case sellerSku
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ProductFees.FeesEstimateIdentifier {
    public enum OptionalFulfillmentProgram: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fbaCore
        case fbaSnl
        case fbaEfn
        case other(String)
    }
}
