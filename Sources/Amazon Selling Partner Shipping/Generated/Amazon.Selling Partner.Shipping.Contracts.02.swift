public import Amazon_Selling_Partner_Shipping_Types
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

extension AmazonSellingPartnerShippingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shipments: Shipments.Interface, Sendable {
        public protocol Interface {
            var containers: AmazonSellingPartnerShippingContracts.API.Shipments.Containers { get }
            func create(
                _ request: AmazonSellingPartnerShippingContracts.API.Shipments.Request.Create
            ) async throws(Amazon.`Selling Partner`.Shipping.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CreateHeaders, Amazon.`Selling Partner`.Shipping.CreateShipmentResponse>
            func get(
                shipmentId: String
            ) async throws(Amazon.`Selling Partner`.Shipping.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Reply.GetHeaders, Amazon.`Selling Partner`.Shipping.GetShipmentResponse>
            func cancel(
                shipmentId: String
            ) async throws(Amazon.`Selling Partner`.Shipping.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CancelHeaders, Amazon.`Selling Partner`.Shipping.CancelShipmentResponse>
            func purchaseLabels(
                shipmentId: String,
                _ request: AmazonSellingPartnerShippingContracts.API.Shipments.Request.PurchaseLabels
            ) async throws(Amazon.`Selling Partner`.Shipping.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Reply.PurchaseLabelsHeaders, Amazon.`Selling Partner`.Shipping.PurchaseLabelsResponse>
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments: HTTP.Interface {}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "shipping/v1/shipments"
        HTTP.Body.json(AmazonSellingPartnerShippingContracts.API.Shipments.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Shipping.CreateShipmentResponse.Codec>
            >,
            Amazon.`Selling Partner`.Shipping.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Shipping.CreateShipmentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Shipping.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "shipping/v1/shipments"
        \.shipmentId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerShippingContracts.API.Shipments.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Shipping.GetShipmentResponse.Codec>
            >,
            Amazon.`Selling Partner`.Shipping.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerShippingContracts.API.Shipments.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Shipping.GetShipmentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Shipping.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "shipping/v1/shipments"
        \.shipmentId
        "cancel"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CancelHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Shipping.CancelShipmentResponse.Codec>
            >,
            Amazon.`Selling Partner`.Shipping.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CancelHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Shipping.CancelShipmentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Shipping.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.PurchaseLabels: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "shipping/v1/shipments"
        \.shipmentId
        "purchaseLabels"
        HTTP.Body.json(AmazonSellingPartnerShippingContracts.API.Shipments.Request.PurchaseLabels.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerShippingContracts.API.Shipments.Reply.PurchaseLabelsHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Shipping.PurchaseLabelsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Shipping.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerShippingContracts.API.Shipments.Reply.PurchaseLabelsHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Shipping.PurchaseLabelsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Shipping.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments {
    public enum Request {}
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("clientReferenceId")
        public var clientReferenceId: String
        @Named("shipTo")
        public var shipTo: Amazon.`Selling Partner`.Shipping.Address
        @Named("shipFrom")
        public var shipFrom: Amazon.`Selling Partner`.Shipping.Address
        public var containers: [Amazon.`Selling Partner`.Shipping.Container]

        public init(
            clientReferenceId: String,
            shipTo: Amazon.`Selling Partner`.Shipping.Address,
            shipFrom: Amazon.`Selling Partner`.Shipping.Address,
            containers: [Amazon.`Selling Partner`.Shipping.Container]
        ) {
            self.clientReferenceId = clientReferenceId
            self.shipTo = shipTo
            self.shipFrom = shipFrom
            self.containers = containers
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseLabels: Hashable, Sendable, JSON.Coded {
        @Named("rateId")
        public var rateId: String
        @Named("labelSpecification")
        public var labelSpecification: Amazon.`Selling Partner`.Shipping.LabelSpecification

        public init(rateId: String, labelSpecification: Amazon.`Selling Partner`.Shipping.LabelSpecification) {
            self.rateId = rateId
            self.labelSpecification = labelSpecification
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments {
    public enum Reply {}
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Reply {
    public struct CancelHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Reply {
    public struct PurchaseLabelsHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CreateHeaders {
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

extension AmazonSellingPartnerShippingContracts.API.Shipments.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Reply.GetHeaders {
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

extension AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CancelHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CancelHeaders {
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

extension AmazonSellingPartnerShippingContracts.API.Shipments.Reply.PurchaseLabelsHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerShippingContracts.API.Shipments.Reply.PurchaseLabelsHeaders {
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
