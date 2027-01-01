import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var asin: String
        @Named("sellerId")
        public var sellerId: String?
        public var sku: String?
        @Named("fulfillmentType")
        public var fulfillmentType: Amazon.`Selling Partner`.ProductPricing.OfferIdentifier.FulfillmentType?

        public init(marketplaceId: String, asin: String, sellerId: String? = nil, sku: String? = nil, fulfillmentType: Amazon.`Selling Partner`.ProductPricing.OfferIdentifier.FulfillmentType? = nil) {
            self.marketplaceId = marketplaceId
            self.asin = asin
            self.sellerId = sellerId
            self.sku = sku
            self.fulfillmentType = fulfillmentType
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricing.OfferIdentifier.FulfillmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AFN": .afn
            case "MFN": .mfn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .afn: "AFN"
        case .mfn: "MFN"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricing.OfferIdentifier {
    public enum FulfillmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case afn
        case mfn
        case other(String)
    }
}
