public import Amazon_Selling_Partner_Sellers_Types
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

extension AmazonSellingPartnerSellersContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MarketplaceParticipations: MarketplaceParticipations.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Amazon.`Selling Partner`.Sellers.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations.Reply.ListHeaders, Amazon.`Selling Partner`.Sellers.GetMarketplaceParticipationsResponse>
        }
    }
}

extension AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations: HTTP.Interface {}

extension AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "sellers/v1/marketplaceParticipations"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Sellers.GetMarketplaceParticipationsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Sellers.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Sellers.GetMarketplaceParticipationsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Sellers.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations {
    public enum Reply {}
}

extension AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations.Reply.ListHeaders {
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
