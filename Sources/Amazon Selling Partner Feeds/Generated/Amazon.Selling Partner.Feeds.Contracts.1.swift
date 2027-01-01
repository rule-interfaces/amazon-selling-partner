public import Amazon_Selling_Partner_Feeds_Types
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
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AmazonSellingPartnerFeedsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feeds: Feeds.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerFeedsContracts.API.Feeds.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Feeds.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.ListHeaders, Amazon.`Selling Partner`.Feeds.GetFeedsResponse>
            func create(
                _ request: AmazonSellingPartnerFeedsContracts.API.Feeds.Request.Create
            ) async throws(Amazon.`Selling Partner`.Feeds.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.CreateHeaders, Amazon.`Selling Partner`.Feeds.CreateFeedResponse>
            func get(
                feedId: String
            ) async throws(Amazon.`Selling Partner`.Feeds.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.GetHeaders, Amazon.`Selling Partner`.Feeds.Feed>
            func cancel(feedId: String) async throws(Amazon.`Selling Partner`.Feeds.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.CancelHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds: HTTP.Interface {}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "feeds/2021-06-30/feeds"
        HTTP.Query.form(
            AmazonSellingPartnerFeedsContracts.API.Feeds.Request.ListQuery.self
        ).minimum(1, "feedTypes") { $0.feedTypes?.elements.count }.minimum(1, "marketplaceIds") { $0.marketplaceIds?.elements.count }.minimum(1, "processingStatuses") {
            $0.processingStatuses?.elements.count
        }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Feeds.GetFeedsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Feeds.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.ListHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Feeds.GetFeedsResponse.coder)),
            or: Amazon.`Selling Partner`.Feeds.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "feeds/2021-06-30/feeds"
        HTTP.Body.json(AmazonSellingPartnerFeedsContracts.API.Feeds.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Feeds.CreateFeedResponse.Codec>
            >,
            Amazon.`Selling Partner`.Feeds.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.CreateHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Feeds.CreateFeedResponse.coder)),
            or: Amazon.`Selling Partner`.Feeds.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "feeds/2021-06-30/feeds"
        \.feedId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.GetHeaders>, HTTP.Reply.JSON<Amazon.`Selling Partner`.Feeds.Feed.Codec>>,
            Amazon.`Selling Partner`.Feeds.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Feeds.Feed.coder)),
            or: Amazon.`Selling Partner`.Feeds.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "feeds/2021-06-30/feeds"
        \.feedId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.CancelHeaders>, HTTP.Reply.Nothing>,
            Amazon.`Selling Partner`.Feeds.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.CancelHeaders.self), HTTP.Reply.Nothing()), or: Amazon.`Selling Partner`.Feeds.Failure.refusal)
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds {
    public enum Request {}
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("feedTypes")
        public var feedTypes: Amazon.`Selling Partner`.Feeds.Joined<String>?
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Feeds.Joined<String>?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("processingStatuses")
        public var processingStatuses: Amazon.`Selling Partner`.Feeds.Joined<AmazonSellingPartnerFeedsContracts.API.Feeds.Request.ListQuery.ProcessingStatuses>?
        @Named("createdSince")
        public var createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdUntil")
        public var createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            feedTypes: Amazon.`Selling Partner`.Feeds.Joined<String>? = nil,
            marketplaceIds: Amazon.`Selling Partner`.Feeds.Joined<String>? = nil,
            pageSize: Int64? = nil,
            processingStatuses: Amazon.`Selling Partner`.Feeds.Joined<AmazonSellingPartnerFeedsContracts.API.Feeds.Request.ListQuery.ProcessingStatuses>? = nil,
            createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextToken: String? = nil
        ) {
            self.feedTypes = feedTypes
            self.marketplaceIds = marketplaceIds
            self.pageSize = pageSize
            self.processingStatuses = processingStatuses
            self.createdSince = createdSince
            self.createdUntil = createdUntil
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("feedType")
        public var feedType: String
        @Named("marketplaceIds")
        public var marketplaceIds: [String]
        @Named("inputFeedDocumentId")
        public var inputFeedDocumentId: String
        @Named("feedOptions")
        public var feedOptions: [String: String]?

        public init(feedType: String, marketplaceIds: [String], inputFeedDocumentId: String, feedOptions: [String: String]? = nil) {
            self.feedType = feedType
            self.marketplaceIds = marketplaceIds
            self.inputFeedDocumentId = inputFeedDocumentId
            self.feedOptions = feedOptions
        }
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds {
    public enum Reply {}
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Reply {
    public struct CancelHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Request.ListQuery.ProcessingStatuses {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Request.ListQuery {
    public enum ProcessingStatuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancelled = "CANCELLED"
        case done = "DONE"
        case fatal = "FATAL"
        case inProgress = "IN_PROGRESS"
        case inQueue = "IN_QUEUE"
    }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.ListHeaders {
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

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.CreateHeaders {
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

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.GetHeaders {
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

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.CancelHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.CancelHeaders {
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
