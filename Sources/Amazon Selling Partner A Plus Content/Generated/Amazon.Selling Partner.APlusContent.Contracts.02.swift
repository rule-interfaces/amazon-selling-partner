public import Amazon_Selling_Partner_A_Plus_Content_Types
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

extension AmazonSellingPartnerAPlusContentContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentDocuments: ContentDocuments.Interface, Sendable {
        public protocol Interface {
            var asins: AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins { get }
            func list(
                _ query: AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.ListHeaders, Amazon.`Selling Partner`.APlusContent.SearchContentDocumentsResponse>
            func create(
                _ query: AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.CreateQuery,
                _ request: AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.Create
            ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.CreateHeaders, Amazon.`Selling Partner`.APlusContent.PostContentDocumentResponse>
            func get(
                contentReferenceKey: String,
                _ query: AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.GetHeaders, Amazon.`Selling Partner`.APlusContent.GetContentDocumentResponse>
            func update(
                contentReferenceKey: String,
                _ query: AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.UpdateQuery,
                _ request: AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.Update
            ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.UpdateHeaders, Amazon.`Selling Partner`.APlusContent.PostContentDocumentResponse>
            func submit(
                contentReferenceKey: String,
                _ query: AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.SubmitQuery
            ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.SubmitHeaders,
                    Amazon.`Selling Partner`.APlusContent.PostContentDocumentApprovalSubmissionResponse
                >
            func suspend(
                contentReferenceKey: String,
                _ query: AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.SuspendQuery
            ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.SuspendHeaders,
                    Amazon.`Selling Partner`.APlusContent.PostContentDocumentSuspendSubmissionResponse
                >
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments: HTTP.Interface {}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "aplus/2020-11-01/contentDocuments"
        HTTP.Query.form(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.APlusContent.SearchContentDocumentsResponse.Codec>
            >,
            Amazon.`Selling Partner`.APlusContent.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.APlusContent.SearchContentDocumentsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.APlusContent.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "aplus/2020-11-01/contentDocuments"
        HTTP.Query.form(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.CreateQuery.self)
        HTTP.Body.json(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.APlusContent.PostContentDocumentResponse.Codec>
            >,
            Amazon.`Selling Partner`.APlusContent.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.APlusContent.PostContentDocumentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.APlusContent.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "aplus/2020-11-01/contentDocuments"
        \.contentReferenceKey
        HTTP.Query.form(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.GetQuery.self).minimum(1, "includedDataSet") { $0.includedDataSet.elements.count }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.APlusContent.GetContentDocumentResponse.Codec>
            >,
            Amazon.`Selling Partner`.APlusContent.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.APlusContent.GetContentDocumentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.APlusContent.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "aplus/2020-11-01/contentDocuments"
        \.contentReferenceKey
        HTTP.Query.form(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.UpdateQuery.self)
        HTTP.Body.json(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.APlusContent.PostContentDocumentResponse.Codec>
            >,
            Amazon.`Selling Partner`.APlusContent.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.APlusContent.PostContentDocumentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.APlusContent.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "aplus/2020-11-01/contentDocuments"
        \.contentReferenceKey
        "approvalSubmissions"
        HTTP.Query.form(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.SubmitQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.SubmitHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.APlusContent.PostContentDocumentApprovalSubmissionResponse.Codec>
            >,
            Amazon.`Selling Partner`.APlusContent.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.SubmitHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.APlusContent.PostContentDocumentApprovalSubmissionResponse.coder)
            ),
            or: Amazon.`Selling Partner`.APlusContent.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Suspend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "aplus/2020-11-01/contentDocuments"
        \.contentReferenceKey
        "suspendSubmissions"
        HTTP.Query.form(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.SuspendQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.SuspendHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.APlusContent.PostContentDocumentSuspendSubmissionResponse.Codec>
            >,
            Amazon.`Selling Partner`.APlusContent.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.SuspendHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.APlusContent.PostContentDocumentSuspendSubmissionResponse.coder)
            ),
            or: Amazon.`Selling Partner`.APlusContent.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments {
    public enum Request {}
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("pageToken")
        public var pageToken: String?

        public init(marketplaceId: String, pageToken: String? = nil) {
            self.marketplaceId = marketplaceId
            self.pageToken = pageToken
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("contentDocument")
        public var contentDocument: Amazon.`Selling Partner`.APlusContent.ContentDocument

        public init(contentDocument: Amazon.`Selling Partner`.APlusContent.ContentDocument) {
            self.contentDocument = contentDocument
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("includedDataSet")
        public var includedDataSet: Amazon.`Selling Partner`.APlusContent.Joined<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.GetQuery.IncludedDataSet>

        public init(
            marketplaceId: String,
            includedDataSet: Amazon.`Selling Partner`.APlusContent.Joined<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.GetQuery.IncludedDataSet>
        ) {
            self.marketplaceId = marketplaceId
            self.includedDataSet = includedDataSet
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("contentDocument")
        public var contentDocument: Amazon.`Selling Partner`.APlusContent.ContentDocument

        public init(contentDocument: Amazon.`Selling Partner`.APlusContent.ContentDocument) {
            self.contentDocument = contentDocument
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SubmitQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SuspendQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments {
    public enum Reply {}
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply {
    public struct SubmitHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply {
    public struct SuspendHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.ListHeaders {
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

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.CreateHeaders {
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

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.GetQuery.IncludedDataSet {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.GetQuery {
    public enum IncludedDataSet: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case contents = "CONTENTS"
        case metadata = "METADATA"
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.GetHeaders {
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

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.UpdateHeaders {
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

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.SubmitHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.SubmitHeaders {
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

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.SuspendHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.SuspendHeaders {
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
