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
import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339

extension AmazonSellingPartnerInvoicesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply.ListHeaders, Amazon.`Selling Partner`.Invoices.GetInvoicesResponse>
            func get(
                invoiceId: String,
                _ query: AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply.GetHeaders, Amazon.`Selling Partner`.Invoices.GetInvoiceResponse>
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices: HTTP.Interface {}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tax/invoices/2024-06-19/invoices"
        HTTP.Query.form(AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.ListQuery.self).minimum(1, "statuses") { $0.statuses?.elements.count }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Invoices.GetInvoicesResponse.Codec>
            >,
            Amazon.`Selling Partner`.Invoices.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Invoices.GetInvoicesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Invoices.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tax/invoices/2024-06-19/invoices"
        \.invoiceId
        HTTP.Query.form(AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Invoices.GetInvoiceResponse.Codec>
            >,
            Amazon.`Selling Partner`.Invoices.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Invoices.GetInvoiceResponse.coder)),
            or: Amazon.`Selling Partner`.Invoices.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices {
    public enum Request {}
}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("transactionIdentifierName")
        public var transactionIdentifierName: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("transactionType")
        public var transactionType: String?
        @Named("transactionIdentifierId")
        public var transactionIdentifierId: String?
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var series: String?
        @Named("nextToken")
        public var nextToken: String?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.ListQuery.SortOrder?
        @Named("invoiceType")
        public var invoiceType: String?
        public var statuses: Amazon.`Selling Partner`.Invoices.Joined<String>?
        @Named("externalInvoiceId")
        public var externalInvoiceId: String?
        @Named("sortBy")
        public var sortBy: String?
        @Named("warehouseCode")
        public var warehouseCode: String?

        public init(
            marketplaceId: String,
            transactionIdentifierName: String? = nil,
            pageSize: Int64? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            transactionType: String? = nil,
            transactionIdentifierId: String? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            series: String? = nil,
            nextToken: String? = nil,
            sortOrder: AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.ListQuery.SortOrder? = nil,
            invoiceType: String? = nil,
            statuses: Amazon.`Selling Partner`.Invoices.Joined<String>? = nil,
            externalInvoiceId: String? = nil,
            sortBy: String? = nil,
            warehouseCode: String? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.transactionIdentifierName = transactionIdentifierName
            self.pageSize = pageSize
            self.dateEnd = dateEnd
            self.transactionType = transactionType
            self.transactionIdentifierId = transactionIdentifierId
            self.dateStart = dateStart
            self.series = series
            self.nextToken = nextToken
            self.sortOrder = sortOrder
            self.invoiceType = invoiceType
            self.statuses = statuses
            self.externalInvoiceId = externalInvoiceId
            self.sortBy = sortBy
            self.warehouseCode = warehouseCode
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("warehouseCode")
        public var warehouseCode: String?

        public init(marketplaceId: String, warehouseCode: String? = nil) {
            self.marketplaceId = marketplaceId
            self.warehouseCode = warehouseCode
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices {
    public enum Reply {}
}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc = "DESC"
        case asc = "ASC"
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply.ListHeaders {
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

extension AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply.GetHeaders {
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
