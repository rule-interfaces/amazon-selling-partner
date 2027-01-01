public import Amazon_Selling_Partner_Messaging_V1_Types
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

extension AmazonSellingPartnerMessagingV1Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var messages: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages { get }
            var attributes: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Attributes { get }
            func get(
                amazonOrderId: String,
                _ query: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerMessagingV1Contracts.API.Orders.Reply.GetHeaders, Amazon.`Selling Partner`.MessagingV1.GetMessagingActionsForOrderResponse>
        }
    }
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders: HTTP.Interface {}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "messaging/v1/orders"
        \.amazonOrderId
        HTTP.Query.form(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerMessagingV1Contracts.API.Orders.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.MessagingV1.GetMessagingActionsForOrderResponse.Codec>
            >,
            Amazon.`Selling Partner`.MessagingV1.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.MessagingV1.GetMessagingActionsForOrderResponse.coder)
            ),
            or: Amazon.`Selling Partner`.MessagingV1.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders {
    public enum Request {}
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>

        public init(marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>) {
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders {
    public enum Reply {}
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Reply.GetHeaders {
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
