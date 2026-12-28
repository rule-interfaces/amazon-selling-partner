public import Amazon_Selling_Partner_Orders_Types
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

extension AmazonSellingPartnerOrdersContracts.API.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancellation: Cancellation.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                orderId: String,
                _ request: AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.RequestValues.CallAsFunction
            ) async throws(Amazon.SellingPartner.Orders.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.Reply.CallAsFunctionHeaders, JSON>
        }
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation: HTTP.Interface {}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orders/2026-01-01/orders"
        \.orderId
        "cancellation"
        HTTP.Body.json(AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.Reply.CallAsFunctionHeaders>, HTTP.Reply.JSON<JSON.Codec>>,
            Amazon.SellingPartner.Orders.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.Reply.CallAsFunctionHeaders.self), HTTP.Reply.JSON(JSON.coder)),
            or: Amazon.SellingPartner.Orders.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation {
    public enum RequestValues {}
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("cancelReasonCode")
        public var cancelReasonCode: AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.RequestValues.CallAsFunction.CancelReasonCode

        public init(cancelReasonCode: AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.RequestValues.CallAsFunction.CancelReasonCode) {
            self.cancelReasonCode = cancelReasonCode
        }
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation {
    public enum Reply {}
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.Reply {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.RequestValues.CallAsFunction.CancelReasonCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_INVENTORY": .noInventory
            case "BUYER_CANCELLED": .buyerCancelled
            case "SHIPPING_ADDRESS_UNDELIVERABLE": .shippingAddressUndeliverable
            case "CUSTOMER_EXCHANGE": .customerExchange
            case "PRICING_ERROR": .pricingError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noInventory: "NO_INVENTORY"
        case .buyerCancelled: "BUYER_CANCELLED"
        case .shippingAddressUndeliverable: "SHIPPING_ADDRESS_UNDELIVERABLE"
        case .customerExchange: "CUSTOMER_EXCHANGE"
        case .pricingError: "PRICING_ERROR"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.RequestValues.CallAsFunction {
    public enum CancelReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noInventory
        case buyerCancelled
        case shippingAddressUndeliverable
        case customerExchange
        case pricingError
        case other(String)
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.Reply.CallAsFunctionHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.Reply.CallAsFunctionHeaders {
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
