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
    public struct Schedules: Schedules.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerReportsContracts.API.Schedules.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Reports.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Schedules.Reply.ListHeaders, Amazon.`Selling Partner`.Reports.ReportScheduleList>
            func create(
                _ request: AmazonSellingPartnerReportsContracts.API.Schedules.Request.Create
            ) async throws(Amazon.`Selling Partner`.Reports.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CreateHeaders, Amazon.`Selling Partner`.Reports.CreateReportScheduleResponse>
            func get(
                reportScheduleId: String
            ) async throws(Amazon.`Selling Partner`.Reports.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Schedules.Reply.GetHeaders, Amazon.`Selling Partner`.Reports.ReportSchedule>
            func cancel(
                reportScheduleId: String
            ) async throws(Amazon.`Selling Partner`.Reports.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CancelHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules: HTTP.Interface {}

extension AmazonSellingPartnerReportsContracts.API.Schedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "reports/2021-06-30/schedules"
        HTTP.Query.form(AmazonSellingPartnerReportsContracts.API.Schedules.Request.ListQuery.self).minimum(1, "reportTypes") { $0.reportTypes.elements.count }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerReportsContracts.API.Schedules.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Reports.ReportScheduleList.Codec>
            >,
            Amazon.`Selling Partner`.Reports.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerReportsContracts.API.Schedules.Reply.ListHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Reports.ReportScheduleList.coder)),
            or: Amazon.`Selling Partner`.Reports.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "reports/2021-06-30/schedules"
        HTTP.Body.json(AmazonSellingPartnerReportsContracts.API.Schedules.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Reports.CreateReportScheduleResponse.Codec>
            >,
            Amazon.`Selling Partner`.Reports.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Reports.CreateReportScheduleResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Reports.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "reports/2021-06-30/schedules"
        \.reportScheduleId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerReportsContracts.API.Schedules.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Reports.ReportSchedule.Codec>
            >,
            Amazon.`Selling Partner`.Reports.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerReportsContracts.API.Schedules.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Reports.ReportSchedule.coder)),
            or: Amazon.`Selling Partner`.Reports.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "reports/2021-06-30/schedules"
        \.reportScheduleId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CancelHeaders>, HTTP.Reply.Nothing>,
            Amazon.`Selling Partner`.Reports.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CancelHeaders.self), HTTP.Reply.Nothing()),
            or: Amazon.`Selling Partner`.Reports.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules {
    public enum Request {}
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("reportTypes")
        public var reportTypes: Amazon.`Selling Partner`.Reports.Joined<String>

        public init(reportTypes: Amazon.`Selling Partner`.Reports.Joined<String>) {
            self.reportTypes = reportTypes
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public var reportType: String
        @Named("marketplaceIds")
        public var marketplaceIds: [String]
        public var period: AmazonSellingPartnerReportsContracts.API.Schedules.Request.Create.Period
        @Named("reportOptions")
        public var reportOptions: [String: String]?
        @Named("nextReportCreationTime")
        public var nextReportCreationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            reportType: String,
            marketplaceIds: [String],
            period: AmazonSellingPartnerReportsContracts.API.Schedules.Request.Create.Period,
            reportOptions: [String: String]? = nil,
            nextReportCreationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.reportType = reportType
            self.marketplaceIds = marketplaceIds
            self.period = period
            self.reportOptions = reportOptions
            self.nextReportCreationTime = nextReportCreationTime
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules {
    public enum Reply {}
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Reply {
    public struct CancelHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Reply.ListHeaders {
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

extension AmazonSellingPartnerReportsContracts.API.Schedules.Request.Create.Period {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PT5M": .pt5m
            case "PT15M": .pt15m
            case "PT30M": .pt30m
            case "PT1H": .pt1h
            case "PT2H": .pt2h
            case "PT4H": .pt4h
            case "PT8H": .pt8h
            case "PT12H": .pt12h
            case "P1D": .p1d
            case "P2D": .p2d
            case "P3D": .p3d
            case "PT84H": .pt84h
            case "P7D": .p7d
            case "P14D": .p14d
            case "P15D": .p15d
            case "P18D": .p18d
            case "P30D": .p30d
            case "P1M": .p1m
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pt5m: "PT5M"
        case .pt15m: "PT15M"
        case .pt30m: "PT30M"
        case .pt1h: "PT1H"
        case .pt2h: "PT2H"
        case .pt4h: "PT4H"
        case .pt8h: "PT8H"
        case .pt12h: "PT12H"
        case .p1d: "P1D"
        case .p2d: "P2D"
        case .p3d: "P3D"
        case .pt84h: "PT84H"
        case .p7d: "P7D"
        case .p14d: "P14D"
        case .p15d: "P15D"
        case .p18d: "P18D"
        case .p30d: "P30D"
        case .p1m: "P1M"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Request.Create {
    public enum Period: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pt5m
        case pt15m
        case pt30m
        case pt1h
        case pt2h
        case pt4h
        case pt8h
        case pt12h
        case p1d
        case p2d
        case p3d
        case pt84h
        case p7d
        case p14d
        case p15d
        case p18d
        case p30d
        case p1m
        case other(String)
    }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CreateHeaders {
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

extension AmazonSellingPartnerReportsContracts.API.Schedules.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Reply.GetHeaders {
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

extension AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CancelHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CancelHeaders {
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
