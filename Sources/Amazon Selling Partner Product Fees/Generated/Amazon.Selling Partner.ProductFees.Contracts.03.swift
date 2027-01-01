public import Amazon_Selling_Partner_Product_Fees_Types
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

extension AmazonSellingPartnerProductFeesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeesEstimate: FeesEstimate.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: [Amazon.`Selling Partner`.ProductFees.FeesEstimateByIdRequest]
            ) async throws(Amazon.`Selling Partner`.ProductFees.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerProductFeesContracts.API.FeesEstimate.Reply.GetHeaders, [Amazon.`Selling Partner`.ProductFees.FeesEstimateResult]>
        }
    }
}

extension AmazonSellingPartnerProductFeesContracts.API.FeesEstimate: HTTP.Interface {}

extension AmazonSellingPartnerProductFeesContracts.API.FeesEstimate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "products/fees/v0/feesEstimate"
        HTTP.Body.json([Amazon.`Selling Partner`.ProductFees.FeesEstimateByIdRequest].self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerProductFeesContracts.API.FeesEstimate.Reply.GetHeaders>,
                HTTP.Reply.JSON<[Amazon.`Selling Partner`.ProductFees.FeesEstimateResult].Codec>
            >,
            Amazon.`Selling Partner`.ProductFees.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerProductFeesContracts.API.FeesEstimate.Reply.GetHeaders.self),
                HTTP.Reply.JSON([Amazon.`Selling Partner`.ProductFees.FeesEstimateResult].coder)
            ),
            or: Amazon.`Selling Partner`.ProductFees.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerProductFeesContracts.API.FeesEstimate {
    public enum Reply {}
}

extension AmazonSellingPartnerProductFeesContracts.API.FeesEstimate.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerProductFeesContracts.API.FeesEstimate.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerProductFeesContracts.API.FeesEstimate.Reply.GetHeaders {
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
