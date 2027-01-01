public import Amazon_Selling_Partner_Promotions_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339

extension AmazonSellingPartnerPromotionsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Promotions: Promotions.Interface, Sendable {
        public protocol Interface {
            var selections: AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections { get }
            func list(
                _ query: AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Promotions.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply.ListHeaders, Amazon.`Selling Partner`.Promotions.SearchPromotionsResponse>
            func get(
                promotionId: String,
                _ query: AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.Promotions.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply.GetHeaders, Amazon.`Selling Partner`.Promotions.GetPromotionResponse>
        }
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions: HTTP.Interface {}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "promotions/2025-12-01/promotions"
        HTTP.Query.form(AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Promotions.SearchPromotionsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Promotions.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Promotions.SearchPromotionsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Promotions.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "promotions/2025-12-01/promotions"
        \.promotionId
        HTTP.Query.form(AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Promotions.GetPromotionResponse.Codec>
            >,
            Amazon.`Selling Partner`.Promotions.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Promotions.GetPromotionResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Promotions.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions {
    public enum Request {}
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Promotions.Joined<String>
        public var locale: String?
        public var statuses: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.Statuses>?
        public var asins: Amazon.`Selling Partner`.Promotions.Joined<String>?
        public var skus: Amazon.`Selling Partner`.Promotions.Joined<String>?
        @Named("promotionTypes")
        public var promotionTypes: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.PromotionTypes>?
        @Named("startDateBefore")
        public var startDateBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("startDateAfter")
        public var startDateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endDateBefore")
        public var endDateBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endDateAfter")
        public var endDateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updateDateAfter")
        public var updateDateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updateDateBefore")
        public var updateDateBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("paginationToken")
        public var paginationToken: String?
        public var revision: AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.Revision?
        public var limit: Int64?
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.IncludedData>?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.Promotions.Joined<String>,
            locale: String? = nil,
            statuses: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.Statuses>? = nil,
            asins: Amazon.`Selling Partner`.Promotions.Joined<String>? = nil,
            skus: Amazon.`Selling Partner`.Promotions.Joined<String>? = nil,
            promotionTypes: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.PromotionTypes>? = nil,
            startDateBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startDateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDateBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updateDateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updateDateBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            paginationToken: String? = nil,
            revision: AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.Revision? = nil,
            limit: Int64? = nil,
            includedData: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.IncludedData>? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.locale = locale
            self.statuses = statuses
            self.asins = asins
            self.skus = skus
            self.promotionTypes = promotionTypes
            self.startDateBefore = startDateBefore
            self.startDateAfter = startDateAfter
            self.endDateBefore = endDateBefore
            self.endDateAfter = endDateAfter
            self.updateDateAfter = updateDateAfter
            self.updateDateBefore = updateDateBefore
            self.paginationToken = paginationToken
            self.revision = revision
            self.limit = limit
            self.includedData = includedData
        }
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.GetQuery.IncludedData>?
        public var locale: String?

        public init(includedData: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.GetQuery.IncludedData>? = nil, locale: String? = nil) {
            self.includedData = includedData
            self.locale = locale
        }
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions {
    public enum Reply {}
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.Statuses {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.PromotionTypes {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.Revision {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery {
    public enum Statuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case processing = "PROCESSING"
        case upcoming = "UPCOMING"
        case running = "RUNNING"
        case expired = "EXPIRED"
        case failed = "FAILED"
        case cancelling = "CANCELLING"
        case cancelled = "CANCELLED"
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery {
    public enum PromotionTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case basketBuilding = "BASKET_BUILDING"
        case deal = "DEAL"
        case priceDiscount = "PRICE_DISCOUNT"
        case coupon = "COUPON"
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery {
    public enum Revision: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case latest = "LATEST"
        case published = "PUBLISHED"
        case any = "ANY"
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case issues = "ISSUES"
        case customerSegments = "CUSTOMER_SEGMENTS"
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.GetQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.GetQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case issues = "ISSUES"
        case selection = "SELECTION"
        case customerSegments = "CUSTOMER_SEGMENTS"
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}
