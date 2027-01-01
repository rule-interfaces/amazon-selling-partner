public import Amazon_Selling_Partner_A_Plus_Content_Types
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

extension AmazonSellingPartnerAPlusContentContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentPublishRecords: ContentPublishRecords.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Reply.ListHeaders, Amazon.`Selling Partner`.APlusContent.SearchContentPublishRecordsResponse>
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords: HTTP.Interface {}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "aplus/2020-11-01/contentPublishRecords"
        HTTP.Query.form(AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.APlusContent.SearchContentPublishRecordsResponse.Codec>
            >,
            Amazon.`Selling Partner`.APlusContent.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.APlusContent.SearchContentPublishRecordsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.APlusContent.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords {
    public enum Request {}
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var asin: String
        @Named("pageToken")
        public var pageToken: String?

        public init(marketplaceId: String, asin: String, pageToken: String? = nil) {
            self.marketplaceId = marketplaceId
            self.asin = asin
            self.pageToken = pageToken
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords {
    public enum Reply {}
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Reply.ListHeaders {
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
