public import Amazon_Selling_Partner_Finances_Invoices_Types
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

extension AmazonSellingPartnerFinancesInvoicesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.FinancesInvoices.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply.ListHeaders, Amazon.`Selling Partner`.FinancesInvoices.GetInvoicesResponse>
            func get(
                invoiceIdentifier: String,
                _ query: AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.FinancesInvoices.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply.GetHeaders, Amazon.`Selling Partner`.FinancesInvoices.GetInvoiceResponse>
        }
    }
}

extension AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices: HTTP.Interface {}

extension AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/invoices/2026-06-25/invoices"
        HTTP.Query.form(AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FinancesInvoices.GetInvoicesResponse.Codec>
            >,
            Amazon.`Selling Partner`.FinancesInvoices.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FinancesInvoices.GetInvoicesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FinancesInvoices.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/invoices/2026-06-25/invoices"
        \.invoiceIdentifier
        HTTP.Query.form(AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FinancesInvoices.GetInvoiceResponse.Codec>
            >,
            Amazon.`Selling Partner`.FinancesInvoices.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FinancesInvoices.GetInvoiceResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FinancesInvoices.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices {
    public enum Request {}
}

extension AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("nextToken")
        public var nextToken: String?
        @Named("fromIssueDate")
        public var fromIssueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("toIssueDate")
        public var toIssueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("invoicesModifiedAfter")
        public var invoicesModifiedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            marketplaceId: String,
            nextToken: String? = nil,
            fromIssueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            toIssueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            invoicesModifiedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.nextToken = nextToken
            self.fromIssueDate = fromIssueDate
            self.toIssueDate = toIssueDate
            self.invoicesModifiedAfter = invoicesModifiedAfter
        }
    }
}

extension AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("nextTokenForLineItems")
        public var nextTokenForLineItems: String?

        public init(marketplaceId: String, nextTokenForLineItems: String? = nil) {
            self.marketplaceId = marketplaceId
            self.nextTokenForLineItems = nextTokenForLineItems
        }
    }
}

extension AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices {
    public enum Reply {}
}

extension AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply.ListHeaders {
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

extension AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply.GetHeaders {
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
