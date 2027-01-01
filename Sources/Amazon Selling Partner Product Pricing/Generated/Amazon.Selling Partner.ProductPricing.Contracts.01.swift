public import Amazon_Selling_Partner_Product_Pricing_Types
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

extension AmazonSellingPartnerProductPricingContracts.API.Offer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeaturedOfferExpectedPrice: FeaturedOfferExpectedPrice.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Request.Get
            ) async throws(Amazon.`Selling Partner`.ProductPricing.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Reply.GetHeaders,
                    Amazon.`Selling Partner`.ProductPricing.GetFeaturedOfferExpectedPriceBatchResponse
                >
        }
    }
}

extension AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice: HTTP.Interface {}

extension AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "batches/products/pricing/2022-05-01/offer/featuredOfferExpectedPrice"
        HTTP.Body.json(AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ProductPricing.GetFeaturedOfferExpectedPriceBatchResponse.Codec>
            >,
            Amazon.`Selling Partner`.ProductPricing.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ProductPricing.GetFeaturedOfferExpectedPriceBatchResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ProductPricing.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice {
    public enum Request {}
}

extension AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var requests: [Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceRequest]?

        public init(requests: [Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceRequest]? = nil) {
            self.requests = requests
        }
    }
}

extension AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice {
    public enum Reply {}
}

extension AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Reply.GetHeaders {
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
