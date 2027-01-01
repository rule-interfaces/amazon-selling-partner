public import Amazon_Selling_Partner_Orders_V0_Types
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

extension AmazonSellingPartnerOrdersV0Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var buyerInfo: AmazonSellingPartnerOrdersV0Contracts.API.Orders.BuyerInfo { get }
            var address: AmazonSellingPartnerOrdersV0Contracts.API.Orders.Address { get }
            var orderItems: AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems { get }
            var regulatedInfo: AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo { get }
            func list(
                _ query: AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.ListHeaders, Amazon.`Selling Partner`.OrdersV0.GetOrdersResponse>
            func get(
                orderId: String
            ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.GetHeaders, Amazon.`Selling Partner`.OrdersV0.GetOrderResponse>
            func updateShipmentStatus(
                orderId: String,
                _ request: AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus
            ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.UpdateShipmentStatusHeaders, HTTP.Reply.Nothing>
            func confirmShipment(
                orderId: String,
                _ request: AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.ConfirmShipment
            ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.ConfirmShipmentHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders: HTTP.Interface {}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orders/v0/orders"
        HTTP.Query.form(AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.OrdersV0.GetOrdersResponse.Codec>
            >,
            Amazon.`Selling Partner`.OrdersV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.ListHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.OrdersV0.GetOrdersResponse.coder)),
            or: Amazon.`Selling Partner`.OrdersV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orders/v0/orders"
        \.orderId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.OrdersV0.GetOrderResponse.Codec>
            >,
            Amazon.`Selling Partner`.OrdersV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.OrdersV0.GetOrderResponse.coder)),
            or: Amazon.`Selling Partner`.OrdersV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.UpdateShipmentStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orders/v0/orders"
        \.orderId
        "shipment"
        HTTP.Body.json(AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.UpdateShipmentStatusHeaders>, HTTP.Reply.Nothing>,
            Amazon.`Selling Partner`.OrdersV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.UpdateShipmentStatusHeaders.self), HTTP.Reply.Nothing()),
            or: Amazon.`Selling Partner`.OrdersV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.ConfirmShipment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orders/v0/orders"
        \.orderId
        "shipmentConfirmation"
        HTTP.Body.json(AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.ConfirmShipment.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.ConfirmShipmentHeaders>, HTTP.Reply.Nothing>,
            Amazon.`Selling Partner`.OrdersV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.ConfirmShipmentHeaders.self), HTTP.Reply.Nothing()),
            or: Amazon.`Selling Partner`.OrdersV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders {
    public enum Request {}
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("MarketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.OrdersV0.Joined<String>
        @Named("CreatedAfter")
        public var createdAfter: String?
        @Named("CreatedBefore")
        public var createdBefore: String?
        @Named("LastUpdatedAfter")
        public var lastUpdatedAfter: String?
        @Named("LastUpdatedBefore")
        public var lastUpdatedBefore: String?
        @Named("OrderStatuses")
        public var orderStatuses: Amazon.`Selling Partner`.OrdersV0.Joined<String>?
        @Named("FulfillmentChannels")
        public var fulfillmentChannels: Amazon.`Selling Partner`.OrdersV0.Joined<String>?
        @Named("PaymentMethods")
        public var paymentMethods: Amazon.`Selling Partner`.OrdersV0.Joined<String>?
        @Named("BuyerEmail")
        public var buyerEmail: String?
        @Named("SellerOrderId")
        public var sellerOrderId: String?
        @Named("MaxResultsPerPage")
        public var maxResultsPerPage: Int64?
        @Named("EasyShipShipmentStatuses")
        public var easyShipShipmentStatuses: Amazon.`Selling Partner`.OrdersV0.Joined<String>?
        @Named("ElectronicInvoiceStatuses")
        public var electronicInvoiceStatuses: Amazon.`Selling Partner`.OrdersV0.Joined<String>?
        @Named("NextToken")
        public var nextToken: String?
        @Named("AmazonOrderIds")
        public var amazonOrderIds: Amazon.`Selling Partner`.OrdersV0.Joined<String>?
        @Named("ActualFulfillmentSupplySourceId")
        public var actualFulfillmentSupplySourceId: String?
        @Named("IsISPU")
        public var isIspu: Bool?
        @Named("StoreChainStoreId")
        public var storeChainStoreId: String?
        @Named("EarliestDeliveryDateBefore")
        public var earliestDeliveryDateBefore: String?
        @Named("EarliestDeliveryDateAfter")
        public var earliestDeliveryDateAfter: String?
        @Named("LatestDeliveryDateBefore")
        public var latestDeliveryDateBefore: String?
        @Named("LatestDeliveryDateAfter")
        public var latestDeliveryDateAfter: String?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.OrdersV0.Joined<String>,
            createdAfter: String? = nil,
            createdBefore: String? = nil,
            lastUpdatedAfter: String? = nil,
            lastUpdatedBefore: String? = nil,
            orderStatuses: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
            fulfillmentChannels: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
            paymentMethods: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
            buyerEmail: String? = nil,
            sellerOrderId: String? = nil,
            maxResultsPerPage: Int64? = nil,
            easyShipShipmentStatuses: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
            electronicInvoiceStatuses: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
            nextToken: String? = nil,
            amazonOrderIds: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
            actualFulfillmentSupplySourceId: String? = nil,
            isIspu: Bool? = nil,
            storeChainStoreId: String? = nil,
            earliestDeliveryDateBefore: String? = nil,
            earliestDeliveryDateAfter: String? = nil,
            latestDeliveryDateBefore: String? = nil,
            latestDeliveryDateAfter: String? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.lastUpdatedAfter = lastUpdatedAfter
            self.lastUpdatedBefore = lastUpdatedBefore
            self.orderStatuses = orderStatuses
            self.fulfillmentChannels = fulfillmentChannels
            self.paymentMethods = paymentMethods
            self.buyerEmail = buyerEmail
            self.sellerOrderId = sellerOrderId
            self.maxResultsPerPage = maxResultsPerPage
            self.easyShipShipmentStatuses = easyShipShipmentStatuses
            self.electronicInvoiceStatuses = electronicInvoiceStatuses
            self.nextToken = nextToken
            self.amazonOrderIds = amazonOrderIds
            self.actualFulfillmentSupplySourceId = actualFulfillmentSupplySourceId
            self.isIspu = isIspu
            self.storeChainStoreId = storeChainStoreId
            self.earliestDeliveryDateBefore = earliestDeliveryDateBefore
            self.earliestDeliveryDateAfter = earliestDeliveryDateAfter
            self.latestDeliveryDateBefore = latestDeliveryDateBefore
            self.latestDeliveryDateAfter = latestDeliveryDateAfter
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateShipmentStatus: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("shipmentStatus")
        public var shipmentStatus: AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus.ShipmentStatus
        @Named("orderItems")
        public var orderItems: [AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus.OrderItems]?

        public init(
            marketplaceId: String,
            shipmentStatus: AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus.ShipmentStatus,
            orderItems: [AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus.OrderItems]? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.shipmentStatus = shipmentStatus
            self.orderItems = orderItems
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmShipment: Hashable, Sendable, JSON.Coded {
        @Named("packageDetail")
        public var packageDetail: Amazon.`Selling Partner`.OrdersV0.PackageDetail
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("codCollectionMethod")
        public var codCollectionMethod: String?

        public init(packageDetail: Amazon.`Selling Partner`.OrdersV0.PackageDetail, marketplaceId: String, codCollectionMethod: String? = nil) {
            self.packageDetail = packageDetail
            self.marketplaceId = marketplaceId
            self.codCollectionMethod = codCollectionMethod
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders {
    public enum Reply {}
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply {
    public struct UpdateShipmentStatusHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply {
    public struct ConfirmShipmentHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.ListHeaders {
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

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.GetHeaders {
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

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus.ShipmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ReadyForPickup": .readyForPickup
            case "PickedUp": .pickedUp
            case "RefusedPickup": .refusedPickup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .readyForPickup: "ReadyForPickup"
        case .pickedUp: "PickedUp"
        case .refusedPickup: "RefusedPickup"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus {
    public enum ShipmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readyForPickup
        case pickedUp
        case refusedPickup
        case other(String)
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItems: Hashable, Sendable, JSON.Coded {
        @Named("orderItemId")
        public var orderItemId: String?
        public var quantity: Int64?

        public init(orderItemId: String? = nil, quantity: Int64? = nil) {
            self.orderItemId = orderItemId
            self.quantity = quantity
        }
    }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.UpdateShipmentStatusHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.UpdateShipmentStatusHeaders {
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

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.ConfirmShipmentHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.ConfirmShipmentHeaders {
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
