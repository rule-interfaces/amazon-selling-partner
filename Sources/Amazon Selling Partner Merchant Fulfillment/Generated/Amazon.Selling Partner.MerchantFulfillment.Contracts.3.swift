public import Amazon_Selling_Partner_Merchant_Fulfillment_Types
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

extension AmazonSellingPartnerMerchantFulfillmentContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AdditionalSellerInputs: AdditionalSellerInputs.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Request.Get
            ) async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Reply.GetHeaders,
                    Amazon.`Selling Partner`.MerchantFulfillment.GetAdditionalSellerInputsResponse
                >
        }
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs: HTTP.Interface {}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "mfn/v0/additionalSellerInputs"
        HTTP.Body.json(AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.MerchantFulfillment.GetAdditionalSellerInputsResponse.Codec>
            >,
            Amazon.`Selling Partner`.MerchantFulfillment.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.MerchantFulfillment.GetAdditionalSellerInputsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.MerchantFulfillment.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs {
    public enum Request {}
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("ShippingServiceId")
        public var shippingServiceId: String
        @Named("ShipFromAddress")
        public var shipFromAddress: Amazon.`Selling Partner`.MerchantFulfillment.Address
        @Named("OrderId")
        public var orderId: String

        public init(shippingServiceId: String, shipFromAddress: Amazon.`Selling Partner`.MerchantFulfillment.Address, orderId: String) {
            self.shippingServiceId = shippingServiceId
            self.shipFromAddress = shipFromAddress
            self.orderId = orderId
        }
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs {
    public enum Reply {}
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Reply.GetHeaders {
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
