public import Amazon_Selling_Partner_Data_Kiosk_Types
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

extension AmazonSellingPartnerDataKioskContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queries: Queries.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerDataKioskContracts.API.Queries.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.DataKiosk.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.ListHeaders, Amazon.`Selling Partner`.DataKiosk.GetQueriesResponse>
            func create(
                _ request: AmazonSellingPartnerDataKioskContracts.API.Queries.Request.Create
            ) async throws(Amazon.`Selling Partner`.DataKiosk.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.CreateHeaders, Amazon.`Selling Partner`.DataKiosk.CreateQueryResponse>
            func get(
                queryId: String
            ) async throws(Amazon.`Selling Partner`.DataKiosk.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.GetHeaders, Amazon.`Selling Partner`.DataKiosk.Query>
            func cancel(
                queryId: String
            ) async throws(Amazon.`Selling Partner`.DataKiosk.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.CancelHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries: HTTP.Interface {}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "dataKiosk/2023-11-15/queries"
        HTTP.Query.form(AmazonSellingPartnerDataKioskContracts.API.Queries.Request.ListQuery.self).minimum(1, "processingStatuses") { $0.processingStatuses?.elements.count }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.DataKiosk.GetQueriesResponse.Codec>
            >,
            Amazon.`Selling Partner`.DataKiosk.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.DataKiosk.GetQueriesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.DataKiosk.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "dataKiosk/2023-11-15/queries"
        HTTP.Body.json(AmazonSellingPartnerDataKioskContracts.API.Queries.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.DataKiosk.CreateQueryResponse.Codec>
            >,
            Amazon.`Selling Partner`.DataKiosk.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.DataKiosk.CreateQueryResponse.coder)
            ),
            or: Amazon.`Selling Partner`.DataKiosk.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "dataKiosk/2023-11-15/queries"
        \.queryId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.DataKiosk.Query.Codec>
            >,
            Amazon.`Selling Partner`.DataKiosk.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.DataKiosk.Query.coder)),
            or: Amazon.`Selling Partner`.DataKiosk.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "dataKiosk/2023-11-15/queries"
        \.queryId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.CancelHeaders>, HTTP.Reply.Nothing>,
            Amazon.`Selling Partner`.DataKiosk.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.CancelHeaders.self), HTTP.Reply.Nothing()),
            or: Amazon.`Selling Partner`.DataKiosk.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries {
    public enum Request {}
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("processingStatuses")
        public var processingStatuses: Amazon.`Selling Partner`.DataKiosk.Joined<AmazonSellingPartnerDataKioskContracts.API.Queries.Request.ListQuery.ProcessingStatuses>?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("createdSince")
        public var createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdUntil")
        public var createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("paginationToken")
        public var paginationToken: String?

        public init(
            processingStatuses: Amazon.`Selling Partner`.DataKiosk.Joined<AmazonSellingPartnerDataKioskContracts.API.Queries.Request.ListQuery.ProcessingStatuses>? = nil,
            pageSize: Int64? = nil,
            createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            paginationToken: String? = nil
        ) {
            self.processingStatuses = processingStatuses
            self.pageSize = pageSize
            self.createdSince = createdSince
            self.createdUntil = createdUntil
            self.paginationToken = paginationToken
        }
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String
        @Named("paginationToken")
        public var paginationToken: String?

        public init(query: String, paginationToken: String? = nil) {
            self.query = query
            self.paginationToken = paginationToken
        }
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries {
    public enum Reply {}
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Reply {
    public struct CancelHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Request.ListQuery.ProcessingStatuses {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Request.ListQuery {
    public enum ProcessingStatuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancelled = "CANCELLED"
        case done = "DONE"
        case fatal = "FATAL"
        case inProgress = "IN_PROGRESS"
        case inQueue = "IN_QUEUE"
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.ListHeaders {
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

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.CreateHeaders {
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

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.GetHeaders {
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

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.CancelHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.CancelHeaders {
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
