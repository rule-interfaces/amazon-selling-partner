public import Amazon_Selling_Partner_Invoices_Types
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

extension AmazonSellingPartnerInvoicesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exports: Exports.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerInvoicesContracts.API.Exports.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.ListHeaders, Amazon.`Selling Partner`.Invoices.GetInvoicesExportsResponse>
            func create(
                _ request: AmazonSellingPartnerInvoicesContracts.API.Exports.Request.Create
            ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.CreateHeaders, Amazon.`Selling Partner`.Invoices.ExportInvoicesResponse>
            func get(
                exportId: String,
                _ query: AmazonSellingPartnerInvoicesContracts.API.Exports.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.GetHeaders, Amazon.`Selling Partner`.Invoices.GetInvoicesExportResponse>
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports: HTTP.Interface {}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tax/invoices/2024-06-19/exports"
        HTTP.Query.form(AmazonSellingPartnerInvoicesContracts.API.Exports.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Invoices.GetInvoicesExportsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Invoices.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Invoices.GetInvoicesExportsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Invoices.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tax/invoices/2024-06-19/exports"
        HTTP.Body.json(AmazonSellingPartnerInvoicesContracts.API.Exports.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Invoices.ExportInvoicesResponse.Codec>
            >,
            Amazon.`Selling Partner`.Invoices.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Invoices.ExportInvoicesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Invoices.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tax/invoices/2024-06-19/exports"
        \.exportId
        HTTP.Query.form(AmazonSellingPartnerInvoicesContracts.API.Exports.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Invoices.GetInvoicesExportResponse.Codec>
            >,
            Amazon.`Selling Partner`.Invoices.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Invoices.GetInvoicesExportResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Invoices.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports {
    public enum Request {}
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("nextToken")
        public var nextToken: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: AmazonSellingPartnerInvoicesContracts.API.Exports.Request.ListQuery.Status?
        @Named("warehouseCode")
        public var warehouseCode: String?

        public init(
            marketplaceId: String,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextToken: String? = nil,
            pageSize: Int64? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: AmazonSellingPartnerInvoicesContracts.API.Exports.Request.ListQuery.Status? = nil,
            warehouseCode: String? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.dateStart = dateStart
            self.nextToken = nextToken
            self.pageSize = pageSize
            self.dateEnd = dateEnd
            self.status = status
            self.warehouseCode = warehouseCode
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("externalInvoiceId")
        public var externalInvoiceId: String?
        @Named("fileFormat")
        public var fileFormat: String?
        @Named("invoiceType")
        public var invoiceType: String?
        public var series: String?
        public var statuses: [String]?
        @Named("transactionIdentifier")
        public var transactionIdentifier: Amazon.`Selling Partner`.Invoices.TransactionIdentifier?
        @Named("transactionType")
        public var transactionType: String?
        @Named("warehouseCode")
        public var warehouseCode: String?

        public init(
            marketplaceId: String,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            externalInvoiceId: String? = nil,
            fileFormat: String? = nil,
            invoiceType: String? = nil,
            series: String? = nil,
            statuses: [String]? = nil,
            transactionIdentifier: Amazon.`Selling Partner`.Invoices.TransactionIdentifier? = nil,
            transactionType: String? = nil,
            warehouseCode: String? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.dateEnd = dateEnd
            self.dateStart = dateStart
            self.externalInvoiceId = externalInvoiceId
            self.fileFormat = fileFormat
            self.invoiceType = invoiceType
            self.series = series
            self.statuses = statuses
            self.transactionIdentifier = transactionIdentifier
            self.transactionType = transactionType
            self.warehouseCode = warehouseCode
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("warehouseCode")
        public var warehouseCode: String?

        public init(warehouseCode: String? = nil) {
            self.warehouseCode = warehouseCode
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports {
    public enum Reply {}
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case requested = "REQUESTED"
        case processing = "PROCESSING"
        case done = "DONE"
        case error = "ERROR"
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.ListHeaders {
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

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.CreateHeaders {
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

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.GetHeaders {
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
