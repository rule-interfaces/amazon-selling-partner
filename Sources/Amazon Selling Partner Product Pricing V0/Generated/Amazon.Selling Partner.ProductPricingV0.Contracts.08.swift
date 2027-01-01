public import Amazon_Selling_Partner_Product_Pricing_V0_Types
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

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ListingOffers: ListingOffers.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers.Request.Get
            ) async throws(Amazon.`Selling Partner`.ProductPricingV0.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers.Reply.GetHeaders,
                    Amazon.`Selling Partner`.ProductPricingV0.GetListingOffersBatchResponse
                >
        }
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers: HTTP.Interface {}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "batches/products/pricing/v0/listingOffers"
        HTTP.Body.json(AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ProductPricingV0.GetListingOffersBatchResponse.Codec>
            >,
            Amazon.`Selling Partner`.ProductPricingV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ProductPricingV0.GetListingOffersBatchResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ProductPricingV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers {
    public enum Request {}
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var requests: [Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest]?

        public init(requests: [Amazon.`Selling Partner`.ProductPricingV0.ListingOffersRequest]? = nil) {
            self.requests = requests
        }
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers {
    public enum Reply {}
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers.Reply.GetHeaders {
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
