public import Amazon_Selling_Partner_Feeds_Types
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
public import JSON
import JSON_Decimal
public import JSON_Macros

extension AmazonSellingPartnerFeedsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Documents: Documents.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AmazonSellingPartnerFeedsContracts.API.Documents.Request.Create
            ) async throws(Amazon.`Selling Partner`.Feeds.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFeedsContracts.API.Documents.Reply.CreateHeaders, Amazon.`Selling Partner`.Feeds.CreateFeedDocumentResponse>
            func get(
                feedDocumentId: String,
                _ query: AmazonSellingPartnerFeedsContracts.API.Documents.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.Feeds.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerFeedsContracts.API.Documents.Reply.GetHeaders, Amazon.`Selling Partner`.Feeds.FeedDocument>
        }
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Documents: HTTP.Interface {}

extension AmazonSellingPartnerFeedsContracts.API.Documents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "feeds/2021-06-30/documents"
        HTTP.Body.json(AmazonSellingPartnerFeedsContracts.API.Documents.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFeedsContracts.API.Documents.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Feeds.CreateFeedDocumentResponse.Codec>
            >,
            Amazon.`Selling Partner`.Feeds.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFeedsContracts.API.Documents.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Feeds.CreateFeedDocumentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Feeds.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Documents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "feeds/2021-06-30/documents"
        \.feedDocumentId
        HTTP.Query.form(AmazonSellingPartnerFeedsContracts.API.Documents.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFeedsContracts.API.Documents.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Feeds.FeedDocument.Codec>
            >,
            Amazon.`Selling Partner`.Feeds.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerFeedsContracts.API.Documents.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Feeds.FeedDocument.coder)),
            or: Amazon.`Selling Partner`.Feeds.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Documents {
    public enum Request {}
}

extension AmazonSellingPartnerFeedsContracts.API.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("contentType")
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("enableContentEncodingUrlHeader")
        public var enableContentEncodingUrlHeader: Bool?

        public init(enableContentEncodingUrlHeader: Bool? = nil) {
            self.enableContentEncodingUrlHeader = enableContentEncodingUrlHeader
        }
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Documents {
    public enum Reply {}
}

extension AmazonSellingPartnerFeedsContracts.API.Documents.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Documents.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Documents.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFeedsContracts.API.Documents.Reply.CreateHeaders {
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

extension AmazonSellingPartnerFeedsContracts.API.Documents.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFeedsContracts.API.Documents.Reply.GetHeaders {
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
