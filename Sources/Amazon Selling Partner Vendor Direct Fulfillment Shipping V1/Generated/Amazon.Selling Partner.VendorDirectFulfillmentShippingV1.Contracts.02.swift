public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_V1_Types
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

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShipmentConfirmations: ShipmentConfirmations.Interface, Sendable {
        public protocol Interface {
            func submit(
                _ request: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Request.Submit
            ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Reply.SubmitHeaders,
                    Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.SubmitShipmentConfirmationsResponse
                >
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations: HTTP.Interface {}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vendor/directFulfillment/shipping/v1/shipmentConfirmations"
        HTTP.Body.json(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Request.Submit.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Reply.SubmitHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.SubmitShipmentConfirmationsResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Reply.SubmitHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.SubmitShipmentConfirmationsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations {
    public enum Request {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        @Named("shipmentConfirmations")
        public var shipmentConfirmations: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShipmentConfirmation]?

        public init(shipmentConfirmations: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShipmentConfirmation]? = nil) {
            self.shipmentConfirmations = shipmentConfirmations
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Reply {
    public struct SubmitHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Reply.SubmitHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Reply.SubmitHeaders {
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
