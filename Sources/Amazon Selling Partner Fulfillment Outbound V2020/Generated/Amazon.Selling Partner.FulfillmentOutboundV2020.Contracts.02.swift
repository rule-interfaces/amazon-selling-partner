public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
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

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Return: Return.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                sellerFulfillmentOrderId: String,
                _ request: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.RequestValues.CallAsFunction
            ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.Reply.CallAsFunctionHeaders,
                    Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentReturnResponse
                >
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "fba/outbound/2020-07-01/fulfillmentOrders"
        \.sellerFulfillmentOrderId
        "return"
        HTTP.Body.json(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.Reply.CallAsFunctionHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentReturnResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.Reply.CallAsFunctionHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentReturnResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return {
    public enum RequestValues {}
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var items: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateReturnItem]

        public init(items: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateReturnItem]) {
            self.items = items
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.Reply {
    public struct CallAsFunctionHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.Reply.CallAsFunctionHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.Reply.CallAsFunctionHeaders {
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
