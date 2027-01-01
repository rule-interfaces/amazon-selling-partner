public import Amazon_Selling_Partner_Promotions_Types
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

extension AmazonSellingPartnerPromotionsContracts.API.Promotions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Selections: Selections.Interface, Sendable {
        public protocol Interface {
            func get(
                promotionId: String,
                selectionId: String,
                _ query: AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.Promotions.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Reply.GetHeaders, Amazon.`Selling Partner`.Promotions.GetSelectionResponse>
        }
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections: HTTP.Interface {}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "promotions/2025-12-01/promotions"
        \.promotionId
        "selections"
        \.selectionId
        HTTP.Query.form(AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Promotions.GetSelectionResponse.Codec>
            >,
            Amazon.`Selling Partner`.Promotions.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Promotions.GetSelectionResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Promotions.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections {
    public enum Request {}
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("revisionId")
        public var revisionId: Int64
        public var locale: String?
        @Named("paginationToken")
        public var paginationToken: String?
        public var limit: Int64?
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.Promotions.Joined<String>?

        public init(revisionId: Int64, locale: String? = nil, paginationToken: String? = nil, limit: Int64? = nil, includedData: Amazon.`Selling Partner`.Promotions.Joined<String>? = nil) {
            self.revisionId = revisionId
            self.locale = locale
            self.paginationToken = paginationToken
            self.limit = limit
            self.includedData = includedData
        }
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections {
    public enum Reply {}
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Reply.GetHeaders {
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
