import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompetitiveSummaryRequest: Hashable, Sendable, JSON.Coded {
        public var asin: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("includedData")
        public var includedData: [Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryRequest.IncludedData]
        public var method: Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryRequest.Method
        public var uri: String
        @Named("lowestPricedOffersInputs")
        public var lowestPricedOffersInputs: [Amazon.`Selling Partner`.ProductPricing.LowestPricedOffersInput]?

        public init(
            asin: String,
            marketplaceId: String,
            includedData: [Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryRequest.IncludedData],
            method: Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryRequest.Method,
            uri: String,
            lowestPricedOffersInputs: [Amazon.`Selling Partner`.ProductPricing.LowestPricedOffersInput]? = nil
        ) {
            self.asin = asin
            self.marketplaceId = marketplaceId
            self.includedData = includedData
            self.method = method
            self.uri = uri
            self.lowestPricedOffersInputs = lowestPricedOffersInputs
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryRequest.IncludedData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "featuredBuyingOptions": .featuredBuyingOptions
            case "referencePrices": .referencePrices
            case "lowestPricedOffers": .lowestPricedOffers
            case "similarItems": .similarItems
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .featuredBuyingOptions: "featuredBuyingOptions"
        case .referencePrices: "referencePrices"
        case .lowestPricedOffers: "lowestPricedOffers"
        case .similarItems: "similarItems"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryRequest.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "PUT": .put
            case "PATCH": .patch
            case "DELETE": .delete
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .put: "PUT"
        case .patch: "PATCH"
        case .delete: "DELETE"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryRequest {
    public enum IncludedData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case featuredBuyingOptions
        case referencePrices
        case lowestPricedOffers
        case similarItems
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryRequest {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case put
        case patch
        case delete
        case post
        case other(String)
    }
}
