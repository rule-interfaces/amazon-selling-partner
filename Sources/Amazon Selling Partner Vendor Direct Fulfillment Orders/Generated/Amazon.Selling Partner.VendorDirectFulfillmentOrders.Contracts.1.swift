public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders_Types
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
import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PurchaseOrders: PurchaseOrders.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply.ListHeaders, Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.OrderList>
            func get(
                purchaseOrderNumber: String
            ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply.GetHeaders, Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Order>
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders: HTTP.Interface {}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vendor/directFulfillment/orders/2021-12-28/purchaseOrders"
        HTTP.Query.form(AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.OrderList.Codec>
            >,
            Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.OrderList.coder)
            ),
            or: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vendor/directFulfillment/orders/2021-12-28/purchaseOrders"
        \.purchaseOrderNumber
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Order.Codec>
            >,
            Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Order.coder)
            ),
            or: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders {
    public enum Request {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("shipFromPartyId")
        public var shipFromPartyId: String?
        public var status: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery.Status?
        public var limit: Int64?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery.SortOrder?
        @Named("nextToken")
        public var nextToken: String?
        @Named("includeDetails")
        public var includeDetails: String?

        public init(
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            shipFromPartyId: String? = nil,
            status: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery.Status? = nil,
            limit: Int64? = nil,
            sortOrder: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery.SortOrder? = nil,
            nextToken: String? = nil,
            includeDetails: String? = nil
        ) {
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.shipFromPartyId = shipFromPartyId
            self.status = status
            self.limit = limit
            self.sortOrder = sortOrder
            self.nextToken = nextToken
            self.includeDetails = includeDetails
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new = "NEW"
        case shipped = "SHIPPED"
        case accepted = "ACCEPTED"
        case cancelled = "CANCELLED"
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply.ListHeaders {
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

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply.GetHeaders {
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
