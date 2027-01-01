public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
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

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create
            ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Reply.CreateHeaders,
                    Amazon.`Selling Partner`.FulfillmentInbound.CreateMarketplaceItemLabelsResponse
                >
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "inbound/fba/2024-03-20/items/labels"
        HTTP.Body.json(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInbound.CreateMarketplaceItemLabelsResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInbound.CreateMarketplaceItemLabelsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("labelType")
        public var labelType: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create.LabelType
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("mskuQuantities")
        public var mskuQuantities: [Amazon.`Selling Partner`.FulfillmentInbound.MskuQuantity]
        public var height: Double?
        @Named("localeCode")
        public var localeCode: String?
        @Named("pageType")
        public var pageType: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create.PageType?
        public var width: Double?

        public init(
            labelType: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create.LabelType,
            marketplaceId: String,
            mskuQuantities: [Amazon.`Selling Partner`.FulfillmentInbound.MskuQuantity],
            height: Double? = nil,
            localeCode: String? = nil,
            pageType: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create.PageType? = nil,
            width: Double? = nil
        ) {
            self.labelType = labelType
            self.marketplaceId = marketplaceId
            self.mskuQuantities = mskuQuantities
            self.height = height
            self.localeCode = localeCode
            self.pageType = pageType
            self.width = width
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create.LabelType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD_FORMAT": .standardFormat
            case "THERMAL_PRINTING": .thermalPrinting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standardFormat: "STANDARD_FORMAT"
        case .thermalPrinting: "THERMAL_PRINTING"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create.PageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A4_21": .a421
            case "A4_24": .a424
            case "A4_24_64x33": .a42464X33
            case "A4_24_66x35": .a42466X35
            case "A4_24_70x36": .a42470X36
            case "A4_24_70x37": .a42470X37
            case "A4_24i": .a424I
            case "A4_27": .a427
            case "A4_40_52x29": .a44052X29
            case "A4_44_48x25": .a44448X25
            case "Letter_30": .letter30
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a421: "A4_21"
        case .a424: "A4_24"
        case .a42464X33: "A4_24_64x33"
        case .a42466X35: "A4_24_66x35"
        case .a42470X36: "A4_24_70x36"
        case .a42470X37: "A4_24_70x37"
        case .a424I: "A4_24i"
        case .a427: "A4_27"
        case .a44052X29: "A4_40_52x29"
        case .a44448X25: "A4_44_48x25"
        case .letter30: "Letter_30"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create {
    public enum LabelType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standardFormat
        case thermalPrinting
        case other(String)
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create {
    public enum PageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a421
        case a424
        case a42464X33
        case a42466X35
        case a42470X36
        case a42470X37
        case a424I
        case a427
        case a44052X29
        case a44448X25
        case letter30
        case other(String)
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}
