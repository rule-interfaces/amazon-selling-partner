public import Amazon_Selling_Partner_Data_Kiosk_Types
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

extension AmazonSellingPartnerDataKioskContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Documents: Documents.Interface, Sendable {
        public protocol Interface {
            func get(
                documentId: String
            ) async throws(Amazon.`Selling Partner`.DataKiosk.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerDataKioskContracts.API.Documents.Reply.GetHeaders, Amazon.`Selling Partner`.DataKiosk.GetDocumentResponse>
        }
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Documents: HTTP.Interface {}

extension AmazonSellingPartnerDataKioskContracts.API.Documents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "dataKiosk/2023-11-15/documents"
        \.documentId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerDataKioskContracts.API.Documents.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.DataKiosk.GetDocumentResponse.Codec>
            >,
            Amazon.`Selling Partner`.DataKiosk.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerDataKioskContracts.API.Documents.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.DataKiosk.GetDocumentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.DataKiosk.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Documents {
    public enum Reply {}
}

extension AmazonSellingPartnerDataKioskContracts.API.Documents.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerDataKioskContracts.API.Documents.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerDataKioskContracts.API.Documents.Reply.GetHeaders {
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
