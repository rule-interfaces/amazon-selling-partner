public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AmazonSellingPartnerFulfillmentOutboundContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var cancel: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Cancel { get }
            var status: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status { get }
            var packages: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Packages { get }
            func get(
                orderId: String,
                _ query: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetQuery,
                _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetHeaders
            ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.GetHeaders, Amazon.SellingPartner.FulfillmentOutbound.GetOrderResponse>
            func update(
                orderId: String,
                _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.UpdateHeaders,
                _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.Update
            ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.UpdateHeaders, JSON>
            func list(
                _ query: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListQuery,
                _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListHeaders
            ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.ListHeaders, Amazon.SellingPartner.FulfillmentOutbound.ListOrdersResponse>
            func create(
                _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.CreateHeaders,
                _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.Create
            ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateHeaders, AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateReply>
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fulfillment/outbound/2026-07-04/orders"
        \.orderId
        HTTP.Query.form(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetQuery.self)
        HTTP.Header.record(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.SellingPartner.FulfillmentOutbound.GetOrderResponse.Codec>
            >,
            Amazon.SellingPartner.FulfillmentOutbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.SellingPartner.FulfillmentOutbound.GetOrderResponse.coder)
            ),
            or: Amazon.SellingPartner.FulfillmentOutbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "fulfillment/outbound/2026-07-04/orders"
        \.orderId
        HTTP.Header.record(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.UpdateHeaders>, HTTP.Reply.JSON<JSON.Codec>>,
            Amazon.SellingPartner.FulfillmentOutbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.UpdateHeaders.self), HTTP.Reply.JSON(JSON.coder)),
            or: Amazon.SellingPartner.FulfillmentOutbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fulfillment/outbound/2026-07-04/orders"
        HTTP.Query.form(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListQuery.self)
        HTTP.Header.record(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.SellingPartner.FulfillmentOutbound.ListOrdersResponse.Codec>
            >,
            Amazon.SellingPartner.FulfillmentOutbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.SellingPartner.FulfillmentOutbound.ListOrdersResponse.coder)
            ),
            or: Amazon.SellingPartner.FulfillmentOutbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fulfillment/outbound/2026-07-04/orders"
        HTTP.Header.record(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateHeaders>,
                HTTP.Reply.Cases<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateReply>
            >,
            Amazon.SellingPartner.FulfillmentOutbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateHeaders.self),
                AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateReply.coder
            ),
            or: Amazon.SellingPartner.FulfillmentOutbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var shipments: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetQuery.Shipments?

        public init(shipments: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetQuery.Shipments? = nil) {
            self.shipments = shipments
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("fulfillmentConfiguration")
        public var fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.UpdateOrderFulfillmentConfiguration?

        public init(fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.UpdateOrderFulfillmentConfiguration? = nil) {
            self.fulfillmentConfiguration = fulfillmentConfiguration
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("updatedAfter")
        public var updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("pageToken")
        public var pageToken: String?
        public var shipments: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListQuery.Shipments?

        public init(
            updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageToken: String? = nil,
            shipments: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListQuery.Shipments? = nil
        ) {
            self.updatedAfter = updatedAfter
            self.pageToken = pageToken
            self.shipments = shipments
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        public var destination: Amazon.SellingPartner.FulfillmentOutbound.OrderDestination
        @Named("lineItems")
        public var lineItems: [Amazon.SellingPartner.FulfillmentOutbound.CreateOrderLineItem]
        public var channel: String?
        @Named("fulfillmentConfiguration")
        public var fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.OrderFulfillmentConfiguration?
        public var origin: Amazon.SellingPartner.FulfillmentOutbound.OrderOrigin?
        @Named("paymentInformation")
        public var paymentInformation: Amazon.SellingPartner.FulfillmentOutbound.PaymentInformation?

        public init(
            orderId: String,
            destination: Amazon.SellingPartner.FulfillmentOutbound.OrderDestination,
            lineItems: [Amazon.SellingPartner.FulfillmentOutbound.CreateOrderLineItem],
            channel: String? = nil,
            fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.OrderFulfillmentConfiguration? = nil,
            origin: Amazon.SellingPartner.FulfillmentOutbound.OrderOrigin? = nil,
            paymentInformation: Amazon.SellingPartner.FulfillmentOutbound.PaymentInformation? = nil
        ) {
            self.orderId = orderId
            self.destination = destination
            self.lineItems = lineItems
            self.channel = channel
            self.fulfillmentConfiguration = fulfillmentConfiguration
            self.origin = origin
            self.paymentInformation = paymentInformation
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply {
    public enum CreateReply: Hashable, Sendable {
        case ok(Amazon.SellingPartner.FulfillmentOutbound.CreateOrderResponse)
        case accepted(Amazon.SellingPartner.FulfillmentOutbound.CreateOrderAcceptedResponse)
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetQuery.Shipments {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetQuery {
    public enum Shipments: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case include = "INCLUDE"
        case exclude = "EXCLUDE"
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetHeaders {
    public static var names: [String] { ["x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-fulfillment-service-id")
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId", "x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId, xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId, xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.GetHeaders {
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

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.UpdateHeaders {
    public static var names: [String] { ["x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-fulfillment-service-id")
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId", "x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId, xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId, xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.UpdateHeaders {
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

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListQuery.Shipments {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListQuery {
    public enum Shipments: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case include = "INCLUDE"
        case exclude = "EXCLUDE"
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListHeaders {
    public static var names: [String] { ["x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-fulfillment-service-id")
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId", "x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId, xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId, xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.ListHeaders {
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

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.CreateHeaders {
    public static var names: [String] { ["x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-fulfillment-service-id")
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId", "x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId, xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId, xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateHeaders {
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

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateReply {
    static var coder: HTTP.Reply.Cases<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Amazon.SellingPartner.FulfillmentOutbound.CreateOrderResponse.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Amazon.SellingPartner.FulfillmentOutbound.CreateOrderAcceptedResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Amazon.SellingPartner.FulfillmentOutbound.CreateOrderResponse.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Amazon.SellingPartner.FulfillmentOutbound.CreateOrderAcceptedResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
