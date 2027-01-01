public import Amazon_Selling_Partner_Invoices_Types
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

extension AmazonSellingPartnerInvoicesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attributes: Attributes.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AmazonSellingPartnerInvoicesContracts.API.Attributes.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Attributes.Reply.GetHeaders, Amazon.`Selling Partner`.Invoices.GetInvoicesAttributesResponse>
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Attributes: HTTP.Interface {}

extension AmazonSellingPartnerInvoicesContracts.API.Attributes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tax/invoices/2024-06-19/attributes"
        HTTP.Query.form(AmazonSellingPartnerInvoicesContracts.API.Attributes.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerInvoicesContracts.API.Attributes.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Invoices.GetInvoicesAttributesResponse.Codec>
            >,
            Amazon.`Selling Partner`.Invoices.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerInvoicesContracts.API.Attributes.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Invoices.GetInvoicesAttributesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Invoices.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Attributes {
    public enum Request {}
}

extension AmazonSellingPartnerInvoicesContracts.API.Attributes.Request {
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

extension AmazonSellingPartnerInvoicesContracts.API.Attributes {
    public enum Reply {}
}

extension AmazonSellingPartnerInvoicesContracts.API.Attributes.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.Attributes.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerInvoicesContracts.API.Attributes.Reply.GetHeaders {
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
