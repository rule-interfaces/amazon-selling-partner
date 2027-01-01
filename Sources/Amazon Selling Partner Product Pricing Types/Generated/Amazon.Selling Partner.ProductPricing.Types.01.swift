import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturedOfferExpectedPriceRequest: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var method: Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceRequest.Method
        @Named("marketplaceId")
        public var marketplaceId: String
        public var sku: String
        public var body: JSON?
        public var headers: [String: String]?
        public var segment: Amazon.`Selling Partner`.ProductPricing.Segment?

        public init(
            uri: String,
            method: Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceRequest.Method,
            marketplaceId: String,
            sku: String,
            body: JSON? = nil,
            headers: [String: String]? = nil,
            segment: Amazon.`Selling Partner`.ProductPricing.Segment? = nil
        ) {
            self.uri = uri
            self.method = method
            self.marketplaceId = marketplaceId
            self.sku = sku
            self.body = body
            self.headers = headers
            self.segment = segment
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceRequest.Method {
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

extension Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceRequest {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case put
        case patch
        case delete
        case post
        case other(String)
    }
}
