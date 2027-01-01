public import Amazon_Selling_Partner_Support_Types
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

extension AmazonSellingPartnerSupportContracts.API.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            func list(
                caseId: String,
                _ query: AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Support.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Reply.ListHeaders, Amazon.`Selling Partner`.Support.ListContactsResult>
        }
    }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts: HTTP.Interface {}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "support/2025-02-01/cases"
        \.caseId
        "contacts"
        HTTP.Query.form(AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Support.ListContactsResult.Codec>
            >,
            Amazon.`Selling Partner`.Support.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Support.ListContactsResult.coder)
            ),
            or: Amazon.`Selling Partner`.Support.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts {
    public enum Request {}
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Request.ListQuery.SortOrder?

        public init(maxResults: Int32? = nil, nextToken: String? = nil, sortOrder: AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Request.ListQuery.SortOrder? = nil) {
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.sortOrder = sortOrder
        }
    }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts {
    public enum Reply {}
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.Reply.ListHeaders {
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
