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
    public struct Previews: Previews.Interface, Sendable {
        public protocol Interface {
            func get(
                _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.GetHeaders,
                _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.Get
            ) async throws(Amazon.`Selling Partner`.FulfillmentOutbound.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Reply.GetHeaders, Amazon.`Selling Partner`.FulfillmentOutbound.GetOrderPreviewResponse>
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fulfillment/outbound/2026-07-04/previews"
        HTTP.Header.record(AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.GetHeaders.self)
        HTTP.Body.json(AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentOutbound.GetOrderPreviewResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentOutbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentOutbound.GetOrderPreviewResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentOutbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var destination: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewDestination
        @Named("lineItems")
        public var lineItems: [Amazon.`Selling Partner`.FulfillmentOutbound.PreviewLineItem]
        public var channel: String?
        @Named("fulfillmentConfiguration")
        public var fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewFulfillmentConfiguration?
        public var origin: Amazon.`Selling Partner`.FulfillmentOutbound.OrderOrigin?
        @Named("excludeEstimatedFees")
        public var excludeEstimatedFees: Bool?
        @Named("includePaymentOnDelivery")
        public var includePaymentOnDelivery: Bool?

        public init(
            destination: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewDestination,
            lineItems: [Amazon.`Selling Partner`.FulfillmentOutbound.PreviewLineItem],
            channel: String? = nil,
            fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewFulfillmentConfiguration? = nil,
            origin: Amazon.`Selling Partner`.FulfillmentOutbound.OrderOrigin? = nil,
            excludeEstimatedFees: Bool? = nil,
            includePaymentOnDelivery: Bool? = nil
        ) {
            self.destination = destination
            self.lineItems = lineItems
            self.channel = channel
            self.fulfillmentConfiguration = fulfillmentConfiguration
            self.origin = origin
            self.excludeEstimatedFees = excludeEstimatedFees
            self.includePaymentOnDelivery = includePaymentOnDelivery
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Reply {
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

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.GetHeaders {
    public static var names: [String] { ["x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-fulfillment-service-id")
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId", "x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId, xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId, xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Reply.GetHeaders {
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
