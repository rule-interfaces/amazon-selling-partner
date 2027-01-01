public import Amazon_Selling_Partner_Reports_Types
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

extension AmazonSellingPartnerReportsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Documents: Documents.Interface, Sendable {
        public protocol Interface {
            func get(
                reportDocumentId: String,
                _ query: AmazonSellingPartnerReportsContracts.API.Documents.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.Reports.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Documents.Reply.GetHeaders, Amazon.`Selling Partner`.Reports.ReportDocument>
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Documents: HTTP.Interface {}

extension AmazonSellingPartnerReportsContracts.API.Documents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "reports/2021-06-30/documents"
        \.reportDocumentId
        HTTP.Query.form(AmazonSellingPartnerReportsContracts.API.Documents.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerReportsContracts.API.Documents.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Reports.ReportDocument.Codec>
            >,
            Amazon.`Selling Partner`.Reports.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerReportsContracts.API.Documents.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Reports.ReportDocument.coder)),
            or: Amazon.`Selling Partner`.Reports.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerReportsContracts.API.Documents {
    public enum Request {}
}

extension AmazonSellingPartnerReportsContracts.API.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("enableContentEncodingUrlHeader")
        public var enableContentEncodingUrlHeader: Bool?

        public init(enableContentEncodingUrlHeader: Bool? = nil) {
            self.enableContentEncodingUrlHeader = enableContentEncodingUrlHeader
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Documents {
    public enum Reply {}
}

extension AmazonSellingPartnerReportsContracts.API.Documents.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API.Documents.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerReportsContracts.API.Documents.Reply.GetHeaders {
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
