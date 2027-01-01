public import Amazon_Selling_Partner_Product_Pricing_V0_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON
import JSON_Decimal

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Offers: Offers.Interface, Sendable {
        public protocol Interface {
            func get(
                sellerSku: String,
                _ query: AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.ProductPricingV0.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Reply.GetHeaders, Amazon.`Selling Partner`.ProductPricingV0.GetOffersResponse>
        }
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers: HTTP.Interface {}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "products/pricing/v0/listings"
        \.sellerSku
        "offers"
        HTTP.Query.form(AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ProductPricingV0.GetOffersResponse.Codec>
            >,
            Amazon.`Selling Partner`.ProductPricingV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ProductPricingV0.GetOffersResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ProductPricingV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers {
    public enum Request {}
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("ItemCondition")
        public var itemCondition: AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery.ItemCondition
        @Named("CustomerType")
        public var customerType: AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery.CustomerType?

        public init(
            marketplaceId: String,
            itemCondition: AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery.ItemCondition,
            customerType: AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery.CustomerType? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.itemCondition = itemCondition
            self.customerType = customerType
        }
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers {
    public enum Reply {}
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery.ItemCondition {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery.CustomerType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery {
    public enum ItemCondition: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new = "New"
        case used = "Used"
        case collectible = "Collectible"
        case refurbished = "Refurbished"
        case club = "Club"
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery {
    public enum CustomerType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case consumer = "Consumer"
        case business = "Business"
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}
