public import Amazon_Selling_Partner_Application_Management_Types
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
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface

extension AmazonSellingPartnerApplicationManagementContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientSecret: ClientSecret.Interface, Sendable {
        public protocol Interface {
            func rotate() async throws(Amazon.SellingPartner.ApplicationManagement.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret.Reply.RotateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret: HTTP.Interface {}

extension AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret.Rotate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "applications/2023-11-30/clientSecret"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret.Reply.RotateHeaders>, HTTP.Reply.Nothing>,
            Amazon.SellingPartner.ApplicationManagement.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret.Reply.RotateHeaders.self), HTTP.Reply.Nothing()),
            or: Amazon.SellingPartner.ApplicationManagement.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret {
    public enum Reply {}
}

extension AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret.Reply {
    public struct RotateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret.Reply.RotateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret.Reply.RotateHeaders {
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
