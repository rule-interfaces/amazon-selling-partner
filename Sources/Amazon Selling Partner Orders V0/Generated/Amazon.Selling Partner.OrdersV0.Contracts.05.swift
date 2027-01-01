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
public import JSON
import JSON_Decimal
public import JSON_Macros

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegulatedInfo: RegulatedInfo.Interface, Sendable {
        public protocol Interface {
            func get(
                orderId: String
            ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply.GetHeaders, Amazon.`Selling Partner`.OrdersV0.GetOrderRegulatedInfoResponse>
            func update(
                orderId: String,
                _ request: AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Request.Update
            ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply.UpdateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo: HTTP.Interface {}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orders/v0/orders"
        \.orderId
        "regulatedInfo"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.OrdersV0.GetOrderRegulatedInfoResponse.Codec>
            >,
            Amazon.`Selling Partner`.OrdersV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.OrdersV0.GetOrderRegulatedInfoResponse.coder)
            ),
            or: Amazon.`Selling Partner`.OrdersV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orders/v0/orders"
        \.orderId
        "regulatedInfo"
        HTTP.Body.json(AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply.UpdateHeaders>, HTTP.Reply.Nothing>,
            Amazon.`Selling Partner`.OrdersV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply.UpdateHeaders.self), HTTP.Reply.Nothing()),
            or: Amazon.`Selling Partner`.OrdersV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo {
    public enum Request {}
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("regulatedOrderVerificationStatus")
        public var regulatedOrderVerificationStatus: Amazon.`Selling Partner`.OrdersV0.UpdateVerificationStatusRequestBody

        public init(regulatedOrderVerificationStatus: Amazon.`Selling Partner`.OrdersV0.UpdateVerificationStatusRequestBody) {
            self.regulatedOrderVerificationStatus = regulatedOrderVerificationStatus
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo {
    public enum Reply {}
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply.GetHeaders {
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

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply.UpdateHeaders {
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
