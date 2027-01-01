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
public import JSON_Macros

extension AmazonSellingPartnerProductFeesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Listings: Listings.Interface, Sendable {
        public protocol Interface {
            func feesEstimate(
                sellerSku: String,
                _ request: AmazonSellingPartnerProductFeesContracts.API.Listings.Request.FeesEstimate
            ) async throws(Amazon.`Selling Partner`.ProductFees.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerProductFeesContracts.API.Listings.Reply.FeesEstimateHeaders, Amazon.`Selling Partner`.ProductFees.GetMyFeesEstimateResponse>
        }
    }
}

extension AmazonSellingPartnerProductFeesContracts.API.Listings: HTTP.Interface {}

extension AmazonSellingPartnerProductFeesContracts.API.Listings.FeesEstimate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "products/fees/v0/listings"
        \.sellerSku
        "feesEstimate"
        HTTP.Body.json(AmazonSellingPartnerProductFeesContracts.API.Listings.Request.FeesEstimate.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerProductFeesContracts.API.Listings.Reply.FeesEstimateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ProductFees.GetMyFeesEstimateResponse.Codec>
            >,
            Amazon.`Selling Partner`.ProductFees.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerProductFeesContracts.API.Listings.Reply.FeesEstimateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ProductFees.GetMyFeesEstimateResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ProductFees.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerProductFeesContracts.API.Listings {
    public enum Request {}
}

extension AmazonSellingPartnerProductFeesContracts.API.Listings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeesEstimate: Hashable, Sendable, JSON.Coded {
        @Named("FeesEstimateRequest")
        public var feesEstimateRequest: Amazon.`Selling Partner`.ProductFees.FeesEstimateRequest?

        public init(feesEstimateRequest: Amazon.`Selling Partner`.ProductFees.FeesEstimateRequest? = nil) {
            self.feesEstimateRequest = feesEstimateRequest
        }
    }
}

extension AmazonSellingPartnerProductFeesContracts.API.Listings {
    public enum Reply {}
}

extension AmazonSellingPartnerProductFeesContracts.API.Listings.Reply {
    public struct FeesEstimateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerProductFeesContracts.API.Listings.Reply.FeesEstimateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerProductFeesContracts.API.Listings.Reply.FeesEstimateHeaders {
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
