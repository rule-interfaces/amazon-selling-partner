public import Amazon_Selling_Partner_Vendor_Orders_Types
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

extension AmazonSellingPartnerVendorOrdersContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Acknowledgements: Acknowledgements.Interface, Sendable {
        public protocol Interface {
            func submit(
                _ request: AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Request.Submit
            ) async throws(Amazon.`Selling Partner`.VendorOrders.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Reply.SubmitHeaders, Amazon.`Selling Partner`.VendorOrders.SubmitAcknowledgementResponse>
        }
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements: HTTP.Interface {}

extension AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vendor/orders/v1/acknowledgements"
        HTTP.Body.json(AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Request.Submit.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Reply.SubmitHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorOrders.SubmitAcknowledgementResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorOrders.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Reply.SubmitHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorOrders.SubmitAcknowledgementResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorOrders.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements {
    public enum Request {}
}

extension AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        public var acknowledgements: [Amazon.`Selling Partner`.VendorOrders.OrderAcknowledgement]?

        public init(acknowledgements: [Amazon.`Selling Partner`.VendorOrders.OrderAcknowledgement]? = nil) {
            self.acknowledgements = acknowledgements
        }
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Reply {
    public struct SubmitHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Reply.SubmitHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Reply.SubmitHeaders {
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
