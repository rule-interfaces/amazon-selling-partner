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
public import JSON
import JSON_Decimal
public import JSON_Macros

extension AmazonSellingPartnerSupportContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CasesValue: CasesValue.Interface, Sendable {
        public protocol Interface {
            var contacts: AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts { get }
            func list(
                _ request: AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List
            ) async throws(Amazon.`Selling Partner`.Support.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.ListHeaders, Amazon.`Selling Partner`.Support.ListCasesResult>
            func get(
                caseId: String
            ) async throws(Amazon.`Selling Partner`.Support.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.GetHeaders, Amazon.`Selling Partner`.Support.Case>
        }
    }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue: HTTP.Interface {}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "support/2025-02-01/cases"
        HTTP.Body.json(AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Support.ListCasesResult.Codec>
            >,
            Amazon.`Selling Partner`.Support.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.ListHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Support.ListCasesResult.coder)),
            or: Amazon.`Selling Partner`.Support.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "support/2025-02-01/cases"
        \.caseId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Support.Case.Codec>
            >,
            Amazon.`Selling Partner`.Support.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Support.Case.coder)),
            or: Amazon.`Selling Partner`.Support.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue {
    public enum Request {}
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List.SortOrder?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(sortOrder: AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List.SortOrder? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.sortOrder = sortOrder
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue {
    public enum Reply {}
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List.SortOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASC": .asc
            case "DESC": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "ASC"
        case .desc: "DESC"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.ListHeaders {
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

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSupportContracts.API.CasesValue.Reply.GetHeaders {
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
