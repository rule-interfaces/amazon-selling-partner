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
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Request.Get
            ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Reply.GetHeaders,
                    Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentPreviewResponse
                >
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fba/outbound/2020-07-01/fulfillmentOrders/preview"
        HTTP.Body.json(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentPreviewResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentPreviewResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var address: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address
        public var items: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentPreviewItem]
        @Named("marketplaceId")
        public var marketplaceId: String?
        @Named("shippingSpeedCategories")
        public var shippingSpeedCategories: [AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Request.Get.ShippingSpeedCategories]?
        @Named("includeCODFulfillmentPreview")
        public var includeCodFulfillmentPreview: Bool?
        @Named("includeDeliveryWindows")
        public var includeDeliveryWindows: Bool?
        @Named("featureConstraints")
        public var featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]?

        public init(
            address: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address,
            items: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentPreviewItem],
            marketplaceId: String? = nil,
            shippingSpeedCategories: [AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Request.Get.ShippingSpeedCategories]? = nil,
            includeCodFulfillmentPreview: Bool? = nil,
            includeDeliveryWindows: Bool? = nil,
            featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]? = nil
        ) {
            self.address = address
            self.items = items
            self.marketplaceId = marketplaceId
            self.shippingSpeedCategories = shippingSpeedCategories
            self.includeCodFulfillmentPreview = includeCodFulfillmentPreview
            self.includeDeliveryWindows = includeDeliveryWindows
            self.featureConstraints = featureConstraints
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Request.Get.ShippingSpeedCategories {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard": .standard
            case "Expedited": .expedited
            case "Priority": .priority
            case "ScheduledDelivery": .scheduledDelivery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "Standard"
        case .expedited: "Expedited"
        case .priority: "Priority"
        case .scheduledDelivery: "ScheduledDelivery"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Request.Get {
    public enum ShippingSpeedCategories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case expedited
        case priority
        case scheduledDelivery
        case other(String)
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Reply.GetHeaders {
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
