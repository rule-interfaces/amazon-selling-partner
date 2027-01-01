public import Amazon_Selling_Partner_Reports_Types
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

extension AmazonSellingPartnerReportsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reports: Reports.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerReportsContracts.API.Reports.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Reports.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Reports.Reply.ListHeaders, Amazon.`Selling Partner`.Reports.GetReportsResponse>
            func create(
                _ request: AmazonSellingPartnerReportsContracts.API.Reports.Request.Create
            ) async throws(Amazon.`Selling Partner`.Reports.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Reports.Reply.CreateHeaders, Amazon.`Selling Partner`.Reports.CreateReportResponse>
            func get(
                reportId: String
            ) async throws(Amazon.`Selling Partner`.Reports.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Reports.Reply.GetHeaders, Amazon.`Selling Partner`.Reports.Report>
            func cancel(
                reportId: String
            ) async throws(Amazon.`Selling Partner`.Reports.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Reports.Reply.CancelHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Reports: HTTP.Interface {}

extension AmazonSellingPartnerReportsContracts.API.Reports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "reports/2021-06-30/reports"
        HTTP.Query.form(
            AmazonSellingPartnerReportsContracts.API.Reports.Request.ListQuery.self
        ).minimum(1, "reportTypes") { $0.reportTypes?.elements.count }.minimum(1, "processingStatuses") { $0.processingStatuses?.elements.count }.minimum(1, "marketplaceIds") {
            $0.marketplaceIds?.elements.count
        }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerReportsContracts.API.Reports.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Reports.GetReportsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Reports.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerReportsContracts.API.Reports.Reply.ListHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Reports.GetReportsResponse.coder)),
            or: Amazon.`Selling Partner`.Reports.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "reports/2021-06-30/reports"
        HTTP.Body.json(AmazonSellingPartnerReportsContracts.API.Reports.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerReportsContracts.API.Reports.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Reports.CreateReportResponse.Codec>
            >,
            Amazon.`Selling Partner`.Reports.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerReportsContracts.API.Reports.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Reports.CreateReportResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Reports.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "reports/2021-06-30/reports"
        \.reportId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerReportsContracts.API.Reports.Reply.GetHeaders>, HTTP.Reply.JSON<Amazon.`Selling Partner`.Reports.Report.Codec>>,
            Amazon.`Selling Partner`.Reports.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerReportsContracts.API.Reports.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Reports.Report.coder)),
            or: Amazon.`Selling Partner`.Reports.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "reports/2021-06-30/reports"
        \.reportId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerReportsContracts.API.Reports.Reply.CancelHeaders>, HTTP.Reply.Nothing>,
            Amazon.`Selling Partner`.Reports.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerReportsContracts.API.Reports.Reply.CancelHeaders.self), HTTP.Reply.Nothing()),
            or: Amazon.`Selling Partner`.Reports.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerReportsContracts.API.Reports {
    public enum Request {}
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("reportTypes")
        public var reportTypes: Amazon.`Selling Partner`.Reports.Joined<String>?
        @Named("processingStatuses")
        public var processingStatuses: Amazon.`Selling Partner`.Reports.Joined<AmazonSellingPartnerReportsContracts.API.Reports.Request.ListQuery.ProcessingStatuses>?
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Reports.Joined<String>?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("createdSince")
        public var createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdUntil")
        public var createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            reportTypes: Amazon.`Selling Partner`.Reports.Joined<String>? = nil,
            processingStatuses: Amazon.`Selling Partner`.Reports.Joined<AmazonSellingPartnerReportsContracts.API.Reports.Request.ListQuery.ProcessingStatuses>? = nil,
            marketplaceIds: Amazon.`Selling Partner`.Reports.Joined<String>? = nil,
            pageSize: Int64? = nil,
            createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextToken: String? = nil
        ) {
            self.reportTypes = reportTypes
            self.processingStatuses = processingStatuses
            self.marketplaceIds = marketplaceIds
            self.pageSize = pageSize
            self.createdSince = createdSince
            self.createdUntil = createdUntil
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public var reportType: String
        @Named("marketplaceIds")
        public var marketplaceIds: [String]
        @Named("reportOptions")
        public var reportOptions: [String: String]?
        @Named("dataStartTime")
        public var dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataEndTime")
        public var dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            reportType: String,
            marketplaceIds: [String],
            reportOptions: [String: String]? = nil,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.reportType = reportType
            self.marketplaceIds = marketplaceIds
            self.reportOptions = reportOptions
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Reports {
    public enum Reply {}
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Reply {
    public struct CancelHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Request.ListQuery.ProcessingStatuses {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Request.ListQuery {
    public enum ProcessingStatuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancelled = "CANCELLED"
        case done = "DONE"
        case fatal = "FATAL"
        case inProgress = "IN_PROGRESS"
        case inQueue = "IN_QUEUE"
    }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Reply.ListHeaders {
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

extension AmazonSellingPartnerReportsContracts.API.Reports.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Reply.CreateHeaders {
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

extension AmazonSellingPartnerReportsContracts.API.Reports.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Reply.GetHeaders {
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

extension AmazonSellingPartnerReportsContracts.API.Reports.Reply.CancelHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerReportsContracts.API.Reports.Reply.CancelHeaders {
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
