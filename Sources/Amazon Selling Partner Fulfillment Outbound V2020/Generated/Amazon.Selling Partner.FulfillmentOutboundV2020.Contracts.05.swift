public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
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

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FulfillmentOrders: FulfillmentOrders.Interface, Sendable {
        public protocol Interface {
            var preview: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview { get }
            var `return`: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return { get }
            var cancel: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Cancel { get }
            var status: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status { get }
            func list(
                _ query: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.ListHeaders,
                    Amazon.`Selling Partner`.FulfillmentOutboundV2020.ListAllFulfillmentOrdersResponse
                >
            func create(
                _ request: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create
            ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.CreateHeaders,
                    Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentOrderResponse
                >
            func get(
                sellerFulfillmentOrderId: String
            ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.GetHeaders,
                    Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentOrderResponse
                >
            func update(
                sellerFulfillmentOrderId: String,
                _ request: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update
            ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.UpdateHeaders,
                    Amazon.`Selling Partner`.FulfillmentOutboundV2020.UpdateFulfillmentOrderResponse
                >
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fba/outbound/2020-07-01/fulfillmentOrders"
        HTTP.Query.form(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentOutboundV2020.ListAllFulfillmentOrdersResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentOutboundV2020.ListAllFulfillmentOrdersResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fba/outbound/2020-07-01/fulfillmentOrders"
        HTTP.Body.json(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentOrderResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentOrderResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fba/outbound/2020-07-01/fulfillmentOrders"
        \.sellerFulfillmentOrderId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentOrderResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentOrderResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "fba/outbound/2020-07-01/fulfillmentOrders"
        \.sellerFulfillmentOrderId
        HTTP.Body.json(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentOutboundV2020.UpdateFulfillmentOrderResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentOutboundV2020.UpdateFulfillmentOrderResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("queryStartDate")
        public var queryStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("nextToken")
        public var nextToken: String?

        public init(queryStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, nextToken: String? = nil) {
            self.queryStartDate = queryStartDate
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sellerFulfillmentOrderId")
        public var sellerFulfillmentOrderId: String
        @Named("displayableOrderId")
        public var displayableOrderId: String
        @Named("displayableOrderDate")
        public var displayableOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("displayableOrderComment")
        public var displayableOrderComment: String
        @Named("shippingSpeedCategory")
        public var shippingSpeedCategory: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.ShippingSpeedCategory
        @Named("destinationAddress")
        public var destinationAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address
        public var items: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentOrderItem]
        @Named("marketplaceId")
        public var marketplaceId: String?
        @Named("deliveryWindow")
        public var deliveryWindow: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryWindow?
        @Named("deliveryPreferences")
        public var deliveryPreferences: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryPreferences?
        @Named("fulfillmentAction")
        public var fulfillmentAction: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.FulfillmentAction?
        @Named("fulfillmentPolicy")
        public var fulfillmentPolicy: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.FulfillmentPolicy?
        @Named("codSettings")
        public var codSettings: Amazon.`Selling Partner`.FulfillmentOutboundV2020.CODSettings?
        @Named("shipFromCountryCode")
        public var shipFromCountryCode: String?
        @Named("notificationEmails")
        public var notificationEmails: [String]?
        @Named("featureConstraints")
        public var featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]?
        @Named("paymentInformation")
        public var paymentInformation: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.PaymentInformation]?

        @inline(never)
        public init(
            sellerFulfillmentOrderId: String,
            displayableOrderId: String,
            displayableOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            displayableOrderComment: String,
            shippingSpeedCategory: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.ShippingSpeedCategory,
            destinationAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address,
            items: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentOrderItem],
            marketplaceId: String? = nil,
            deliveryWindow: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryWindow? = nil,
            deliveryPreferences: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryPreferences? = nil,
            fulfillmentAction: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.FulfillmentAction? = nil,
            fulfillmentPolicy: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.FulfillmentPolicy? = nil,
            codSettings: Amazon.`Selling Partner`.FulfillmentOutboundV2020.CODSettings? = nil,
            shipFromCountryCode: String? = nil,
            notificationEmails: [String]? = nil,
            featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]? = nil,
            paymentInformation: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.PaymentInformation]? = nil
        ) {
            self.sellerFulfillmentOrderId = sellerFulfillmentOrderId
            self.displayableOrderId = displayableOrderId
            self.displayableOrderDate = displayableOrderDate
            self.displayableOrderComment = displayableOrderComment
            self.shippingSpeedCategory = shippingSpeedCategory
            self.destinationAddress = destinationAddress
            self.items = items
            self.marketplaceId = marketplaceId
            self.deliveryWindow = deliveryWindow
            self.deliveryPreferences = deliveryPreferences
            self.fulfillmentAction = fulfillmentAction
            self.fulfillmentPolicy = fulfillmentPolicy
            self.codSettings = codSettings
            self.shipFromCountryCode = shipFromCountryCode
            self.notificationEmails = notificationEmails
            self.featureConstraints = featureConstraints
            self.paymentInformation = paymentInformation
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String?
        @Named("displayableOrderId")
        public var displayableOrderId: String?
        @Named("displayableOrderDate")
        public var displayableOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayableOrderComment")
        public var displayableOrderComment: String?
        @Named("shippingSpeedCategory")
        public var shippingSpeedCategory: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.ShippingSpeedCategory?
        @Named("destinationAddress")
        public var destinationAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address?
        @Named("fulfillmentAction")
        public var fulfillmentAction: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.FulfillmentAction?
        @Named("fulfillmentPolicy")
        public var fulfillmentPolicy: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.FulfillmentPolicy?
        @Named("shipFromCountryCode")
        public var shipFromCountryCode: String?
        @Named("notificationEmails")
        public var notificationEmails: [String]?
        @Named("featureConstraints")
        public var featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]?
        public var items: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.UpdateFulfillmentOrderItem]?

        public init(
            marketplaceId: String? = nil,
            displayableOrderId: String? = nil,
            displayableOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayableOrderComment: String? = nil,
            shippingSpeedCategory: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.ShippingSpeedCategory? = nil,
            destinationAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address? = nil,
            fulfillmentAction: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.FulfillmentAction? = nil,
            fulfillmentPolicy: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.FulfillmentPolicy? = nil,
            shipFromCountryCode: String? = nil,
            notificationEmails: [String]? = nil,
            featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]? = nil,
            items: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.UpdateFulfillmentOrderItem]? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.displayableOrderId = displayableOrderId
            self.displayableOrderDate = displayableOrderDate
            self.displayableOrderComment = displayableOrderComment
            self.shippingSpeedCategory = shippingSpeedCategory
            self.destinationAddress = destinationAddress
            self.fulfillmentAction = fulfillmentAction
            self.fulfillmentPolicy = fulfillmentPolicy
            self.shipFromCountryCode = shipFromCountryCode
            self.notificationEmails = notificationEmails
            self.featureConstraints = featureConstraints
            self.items = items
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.ListHeaders {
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

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.ShippingSpeedCategory {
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

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.FulfillmentAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Ship": .ship
            case "Hold": .hold
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ship: "Ship"
        case .hold: "Hold"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.FulfillmentPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FillOrKill": .fillOrKill
            case "FillAll": .fillAll
            case "FillAllAvailable": .fillAllAvailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fillOrKill: "FillOrKill"
        case .fillAll: "FillAll"
        case .fillAllAvailable: "FillAllAvailable"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create {
    public enum ShippingSpeedCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case expedited
        case priority
        case scheduledDelivery
        case other(String)
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create {
    public enum FulfillmentAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ship
        case hold
        case other(String)
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create {
    public enum FulfillmentPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fillOrKill
        case fillAll
        case fillAllAvailable
        case other(String)
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.CreateHeaders {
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

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.GetHeaders {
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

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.ShippingSpeedCategory {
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

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.FulfillmentAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Ship": .ship
            case "Hold": .hold
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ship: "Ship"
        case .hold: "Hold"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.FulfillmentPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FillOrKill": .fillOrKill
            case "FillAll": .fillAll
            case "FillAllAvailable": .fillAllAvailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fillOrKill: "FillOrKill"
        case .fillAll: "FillAll"
        case .fillAllAvailable: "FillAllAvailable"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update {
    public enum ShippingSpeedCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case expedited
        case priority
        case scheduledDelivery
        case other(String)
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update {
    public enum FulfillmentAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ship
        case hold
        case other(String)
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update {
    public enum FulfillmentPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fillOrKill
        case fillAll
        case fillAllAvailable
        case other(String)
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.UpdateHeaders {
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
