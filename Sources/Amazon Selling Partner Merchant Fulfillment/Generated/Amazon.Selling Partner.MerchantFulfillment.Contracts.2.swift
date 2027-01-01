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
    public struct Shipments: Shipments.Interface, Sendable {
        public protocol Interface {
            func get(
                shipmentId: String
            ) async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.GetHeaders, Amazon.`Selling Partner`.MerchantFulfillment.GetShipmentResponse>
            func cancel(
                shipmentId: String
            ) async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.CancelHeaders, Amazon.`Selling Partner`.MerchantFulfillment.CancelShipmentResponse>
            func create(
                _ request: AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create
            ) async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.CreateHeaders, Amazon.`Selling Partner`.MerchantFulfillment.CreateShipmentResponse>
        }
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments: HTTP.Interface {}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "mfn/v0/shipments"
        \.shipmentId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.MerchantFulfillment.GetShipmentResponse.Codec>
            >,
            Amazon.`Selling Partner`.MerchantFulfillment.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.MerchantFulfillment.GetShipmentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.MerchantFulfillment.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "mfn/v0/shipments"
        \.shipmentId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.CancelHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.MerchantFulfillment.CancelShipmentResponse.Codec>
            >,
            Amazon.`Selling Partner`.MerchantFulfillment.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.CancelHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.MerchantFulfillment.CancelShipmentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.MerchantFulfillment.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "mfn/v0/shipments"
        HTTP.Body.json(AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.MerchantFulfillment.CreateShipmentResponse.Codec>
            >,
            Amazon.`Selling Partner`.MerchantFulfillment.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.MerchantFulfillment.CreateShipmentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.MerchantFulfillment.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments {
    public enum Request {}
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("ShipmentRequestDetails")
        public var shipmentRequestDetails: Amazon.`Selling Partner`.MerchantFulfillment.ShipmentRequestDetails
        @Named("ShippingServiceId")
        public var shippingServiceId: String
        @Named("ShippingServiceOfferId")
        public var shippingServiceOfferId: String?
        @Named("HazmatType")
        public var hazmatType: AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create.HazmatType?
        @Named("LabelFormatOption")
        public var labelFormatOption: Amazon.`Selling Partner`.MerchantFulfillment.LabelFormatOptionRequest?
        @Named("ShipmentLevelSellerInputsList")
        public var shipmentLevelSellerInputsList: [Amazon.`Selling Partner`.MerchantFulfillment.AdditionalSellerInputs]?

        public init(
            shipmentRequestDetails: Amazon.`Selling Partner`.MerchantFulfillment.ShipmentRequestDetails,
            shippingServiceId: String,
            shippingServiceOfferId: String? = nil,
            hazmatType: AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create.HazmatType? = nil,
            labelFormatOption: Amazon.`Selling Partner`.MerchantFulfillment.LabelFormatOptionRequest? = nil,
            shipmentLevelSellerInputsList: [Amazon.`Selling Partner`.MerchantFulfillment.AdditionalSellerInputs]? = nil
        ) {
            self.shipmentRequestDetails = shipmentRequestDetails
            self.shippingServiceId = shippingServiceId
            self.shippingServiceOfferId = shippingServiceOfferId
            self.hazmatType = hazmatType
            self.labelFormatOption = labelFormatOption
            self.shipmentLevelSellerInputsList = shipmentLevelSellerInputsList
        }
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments {
    public enum Reply {}
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply {
    public struct CancelHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.GetHeaders {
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

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.CancelHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.CancelHeaders {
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

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create.HazmatType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "None": .none
            case "LQHazmat": .lqHazmat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "None"
        case .lqHazmat: "LQHazmat"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create {
    public enum HazmatType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case lqHazmat
        case other(String)
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.CreateHeaders {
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
