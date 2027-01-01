public import Amazon_Selling_Partner_Orders_V0_Types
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

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrderItems: OrderItems.Interface, Sendable {
        public protocol Interface {
            var buyerInfo: AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.BuyerInfo { get }
            func list(
                orderId: String,
                _ query: AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.Reply.ListHeaders, Amazon.`Selling Partner`.OrdersV0.GetOrderItemsResponse>
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems: HTTP.Interface {}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orders/v0/orders"
        \.orderId
        "orderItems"
        HTTP.Query.form(AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.OrdersV0.GetOrderItemsResponse.Codec>
            >,
            Amazon.`Selling Partner`.OrdersV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.OrdersV0.GetOrderItemsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.OrdersV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems {
    public enum Request {}
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("NextToken")
        public var nextToken: String?

        public init(nextToken: String? = nil) {
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems {
    public enum Reply {}
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.Reply.ListHeaders {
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
