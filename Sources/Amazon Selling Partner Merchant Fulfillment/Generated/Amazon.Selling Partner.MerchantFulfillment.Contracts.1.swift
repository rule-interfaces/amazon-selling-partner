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
    public struct EligibleShippingServices: EligibleShippingServices.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Request.Get
            ) async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Reply.GetHeaders,
                    Amazon.`Selling Partner`.MerchantFulfillment.GetEligibleShipmentServicesResponse
                >
        }
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices: HTTP.Interface {}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "mfn/v0/eligibleShippingServices"
        HTTP.Body.json(AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.MerchantFulfillment.GetEligibleShipmentServicesResponse.Codec>
            >,
            Amazon.`Selling Partner`.MerchantFulfillment.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.MerchantFulfillment.GetEligibleShipmentServicesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.MerchantFulfillment.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices {
    public enum Request {}
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("ShipmentRequestDetails")
        public var shipmentRequestDetails: Amazon.`Selling Partner`.MerchantFulfillment.ShipmentRequestDetails
        @Named("ShippingOfferingFilter")
        public var shippingOfferingFilter: Amazon.`Selling Partner`.MerchantFulfillment.ShippingOfferingFilter?

        public init(
            shipmentRequestDetails: Amazon.`Selling Partner`.MerchantFulfillment.ShipmentRequestDetails,
            shippingOfferingFilter: Amazon.`Selling Partner`.MerchantFulfillment.ShippingOfferingFilter? = nil
        ) {
            self.shipmentRequestDetails = shipmentRequestDetails
            self.shippingOfferingFilter = shippingOfferingFilter
        }
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices {
    public enum Reply {}
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Reply.GetHeaders {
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
