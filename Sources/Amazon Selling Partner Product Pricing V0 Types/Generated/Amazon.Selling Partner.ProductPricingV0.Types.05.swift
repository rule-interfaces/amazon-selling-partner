import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingOffersRequest: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var method: Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest.Method
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("ItemCondition")
        public var itemCondition: Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest.ItemCondition
        public var headers: [String: String]?
        @Named("CustomerType")
        public var customerType: Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest.CustomerType?

        public init(
            uri: String,
            method: Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest.Method,
            marketplaceId: String,
            itemCondition: Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest.ItemCondition,
            headers: [String: String]? = nil,
            customerType: Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest.CustomerType? = nil
        ) {
            self.uri = uri
            self.method = method
            self.marketplaceId = marketplaceId
            self.itemCondition = itemCondition
            self.headers = headers
            self.customerType = customerType
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest.Method {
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

extension Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest.ItemCondition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "New": .new
            case "Used": .used
            case "Collectible": .collectible
            case "Refurbished": .refurbished
            case "Club": .club
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "New"
        case .used: "Used"
        case .collectible: "Collectible"
        case .refurbished: "Refurbished"
        case .club: "Club"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest.CustomerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Consumer": .consumer
            case "Business": .business
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .consumer: "Consumer"
        case .business: "Business"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case put
        case patch
        case delete
        case post
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest {
    public enum ItemCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case used
        case collectible
        case refurbished
        case club
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest {
    public enum CustomerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consumer
        case business
        case other(String)
    }
}
