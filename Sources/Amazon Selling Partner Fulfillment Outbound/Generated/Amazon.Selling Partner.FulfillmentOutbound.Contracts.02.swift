public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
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

extension AmazonSellingPartnerFulfillmentOutboundContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Offers: Offers.Interface, Sendable {
        public protocol Interface {
            func get(
                _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.GetHeaders,
                _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.Get
            ) async throws(Amazon.`Selling Partner`.FulfillmentOutbound.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Reply.GetHeaders, Amazon.`Selling Partner`.FulfillmentOutbound.GetOffersResponse>
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fulfillment/outbound/2026-07-04/offers"
        HTTP.Header.record(AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.GetHeaders.self)
        HTTP.Body.json(AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentOutbound.GetOffersResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentOutbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentOutbound.GetOffersResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentOutbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var origin: Amazon.`Selling Partner`.FulfillmentOutbound.OrderOrigin
        public var items: [Amazon.`Selling Partner`.FulfillmentOutbound.OfferItem]
        @Named("fulfillmentConfiguration")
        public var fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.OfferFulfillmentConfiguration?
        public var destination: Amazon.`Selling Partner`.FulfillmentOutbound.OfferDestination?

        public init(
            origin: Amazon.`Selling Partner`.FulfillmentOutbound.OrderOrigin,
            items: [Amazon.`Selling Partner`.FulfillmentOutbound.OfferItem],
            fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.OfferFulfillmentConfiguration? = nil,
            destination: Amazon.`Selling Partner`.FulfillmentOutbound.OfferDestination? = nil
        ) {
            self.origin = origin
            self.items = items
            self.fulfillmentConfiguration = fulfillmentConfiguration
            self.destination = destination
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil, xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.GetHeaders {
    public static var names: [String] { ["x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-fulfillment-service-id")
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId", "x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId, xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId, xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?
        @Named("x-amzn-fulfillment-service-id")
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil, xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}
