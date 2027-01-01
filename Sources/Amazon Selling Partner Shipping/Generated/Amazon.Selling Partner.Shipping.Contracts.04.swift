public import Amazon_Selling_Partner_Shipping_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AmazonSellingPartnerShippingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rates: Rates.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: AmazonSellingPartnerShippingContracts.API.Rates.Request.Get
            ) async throws(Amazon.`Selling Partner`.Shipping.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Rates.Reply.GetHeaders, Amazon.`Selling Partner`.Shipping.GetRatesResponse>
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.Rates: HTTP.Interface {}

extension AmazonSellingPartnerShippingContracts.API.Rates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "shipping/v1/rates"
        HTTP.Body.json(AmazonSellingPartnerShippingContracts.API.Rates.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerShippingContracts.API.Rates.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Shipping.GetRatesResponse.Codec>
            >,
            Amazon.`Selling Partner`.Shipping.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerShippingContracts.API.Rates.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Shipping.GetRatesResponse.coder)),
            or: Amazon.`Selling Partner`.Shipping.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerShippingContracts.API.Rates {
    public enum Request {}
}

extension AmazonSellingPartnerShippingContracts.API.Rates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("shipTo")
        public var shipTo: Amazon.`Selling Partner`.Shipping.Address
        @Named("shipFrom")
        public var shipFrom: Amazon.`Selling Partner`.Shipping.Address
        @Named("serviceTypes")
        public var serviceTypes: [AmazonSellingPartnerShippingContracts.API.Rates.Request.Get.ServiceTypes]
        @Named("containerSpecifications")
        public var containerSpecifications: [Amazon.`Selling Partner`.Shipping.ContainerSpecification]
        @Named("shipDate")
        public var shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            shipTo: Amazon.`Selling Partner`.Shipping.Address,
            shipFrom: Amazon.`Selling Partner`.Shipping.Address,
            serviceTypes: [AmazonSellingPartnerShippingContracts.API.Rates.Request.Get.ServiceTypes],
            containerSpecifications: [Amazon.`Selling Partner`.Shipping.ContainerSpecification],
            shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.shipTo = shipTo
            self.shipFrom = shipFrom
            self.serviceTypes = serviceTypes
            self.containerSpecifications = containerSpecifications
            self.shipDate = shipDate
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.Rates {
    public enum Reply {}
}

extension AmazonSellingPartnerShippingContracts.API.Rates.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.Rates.Request.Get.ServiceTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Amazon Shipping Ground": .amazonShippingGround
            case "Amazon Shipping Standard": .amazonShippingStandard
            case "Amazon Shipping Premium": .amazonShippingPremium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazonShippingGround: "Amazon Shipping Ground"
        case .amazonShippingStandard: "Amazon Shipping Standard"
        case .amazonShippingPremium: "Amazon Shipping Premium"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.Rates.Request.Get {
    public enum ServiceTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonShippingGround
        case amazonShippingStandard
        case amazonShippingPremium
        case other(String)
    }
}

extension AmazonSellingPartnerShippingContracts.API.Rates.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerShippingContracts.API.Rates.Reply.GetHeaders {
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
