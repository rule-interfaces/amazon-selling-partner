public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func update(
                orderId: String,
                _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.UpdateHeaders,
                _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.Update
            ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Reply.UpdateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "fulfillment/outbound/2026-07-04/orders"
        \.orderId
        "status"
        HTTP.Header.record(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Reply.UpdateHeaders>, HTTP.Reply.Nothing>,
            Amazon.SellingPartner.FulfillmentOutbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Reply.UpdateHeaders.self), HTTP.Reply.Nothing()),
            or: Amazon.SellingPartner.FulfillmentOutbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznRequestId: String? = nil, xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.UpdateHeaders {
    public static var names: [String] { ["x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-fulfillment-service-id")
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-fulfillment-service-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznFulfillmentServiceId: values.xAmznFulfillmentServiceId)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznFulfillmentServiceId: xAmznFulfillmentServiceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?
        @Named("x-amzn-fulfillment-service-id")
        public var xAmznFulfillmentServiceId: String?

        public init(xAmznRequestId: String? = nil, xAmznFulfillmentServiceId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznFulfillmentServiceId = xAmznFulfillmentServiceId
        }
    }
}
