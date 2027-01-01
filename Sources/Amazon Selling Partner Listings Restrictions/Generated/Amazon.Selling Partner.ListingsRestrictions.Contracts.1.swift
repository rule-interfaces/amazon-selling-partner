public import Amazon_Selling_Partner_Listings_Restrictions_Types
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

extension AmazonSellingPartnerListingsRestrictionsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Restrictions: Restrictions.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.ListingsRestrictions.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Reply.ListHeaders, Amazon.`Selling Partner`.ListingsRestrictions.RestrictionList>
        }
    }
}

extension AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions: HTTP.Interface {}

extension AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "listings/2021-08-01/restrictions"
        HTTP.Query.form(AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ListingsRestrictions.RestrictionList.Codec>
            >,
            Amazon.`Selling Partner`.ListingsRestrictions.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ListingsRestrictions.RestrictionList.coder)
            ),
            or: Amazon.`Selling Partner`.ListingsRestrictions.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions {
    public enum Request {}
}

extension AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var asin: String
        @Named("sellerId")
        public var sellerId: String
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.ListingsRestrictions.Joined<String>
        @Named("conditionType")
        public var conditionType: AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Request.ListQuery.ConditionType?
        @Named("reasonLocale")
        public var reasonLocale: String?
        @Named("productType")
        public var productType: String?

        public init(
            asin: String,
            sellerId: String,
            marketplaceIds: Amazon.`Selling Partner`.ListingsRestrictions.Joined<String>,
            conditionType: AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Request.ListQuery.ConditionType? = nil,
            reasonLocale: String? = nil,
            productType: String? = nil
        ) {
            self.asin = asin
            self.sellerId = sellerId
            self.marketplaceIds = marketplaceIds
            self.conditionType = conditionType
            self.reasonLocale = reasonLocale
            self.productType = productType
        }
    }
}

extension AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions {
    public enum Reply {}
}

extension AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Request.ListQuery.ConditionType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Request.ListQuery {
    public enum ConditionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case newNew = "new_new"
        case newOpenBox = "new_open_box"
        case newOem = "new_oem"
        case refurbishedRefurbished = "refurbished_refurbished"
        case usedLikeNew = "used_like_new"
        case usedVeryGood = "used_very_good"
        case usedGood = "used_good"
        case usedAcceptable = "used_acceptable"
        case collectibleLikeNew = "collectible_like_new"
        case collectibleVeryGood = "collectible_very_good"
        case collectibleGood = "collectible_good"
        case collectibleAcceptable = "collectible_acceptable"
        case clubClub = "club_club"
    }
}

extension AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Reply.ListHeaders {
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
