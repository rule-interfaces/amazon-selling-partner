public import Amazon_Selling_Partner_Vendor_Orders_Types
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

extension AmazonSellingPartnerVendorOrdersContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PurchaseOrders: PurchaseOrders.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.VendorOrders.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply.ListHeaders, Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrdersResponse>
            func get(
                purchaseOrderNumber: String
            ) async throws(Amazon.`Selling Partner`.VendorOrders.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply.GetHeaders, Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrderResponse>
        }
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders: HTTP.Interface {}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vendor/orders/v1/purchaseOrders"
        HTTP.Query.form(AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrdersResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorOrders.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrdersResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorOrders.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vendor/orders/v1/purchaseOrders"
        \.purchaseOrderNumber
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrderResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorOrders.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrderResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorOrders.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders {
    public enum Request {}
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery.SortOrder?
        @Named("nextToken")
        public var nextToken: String?
        @Named("includeDetails")
        public var includeDetails: String?
        @Named("changedAfter")
        public var changedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("changedBefore")
        public var changedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("poItemState")
        public var poItemState: String?
        @Named("isPOChanged")
        public var isPoChanged: String?
        @Named("purchaseOrderState")
        public var purchaseOrderState: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery.PurchaseOrderState?
        @Named("orderingVendorCode")
        public var orderingVendorCode: String?

        public init(
            limit: Int64? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortOrder: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery.SortOrder? = nil,
            nextToken: String? = nil,
            includeDetails: String? = nil,
            changedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            changedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            poItemState: String? = nil,
            isPoChanged: String? = nil,
            purchaseOrderState: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery.PurchaseOrderState? = nil,
            orderingVendorCode: String? = nil
        ) {
            self.limit = limit
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.sortOrder = sortOrder
            self.nextToken = nextToken
            self.includeDetails = includeDetails
            self.changedAfter = changedAfter
            self.changedBefore = changedBefore
            self.poItemState = poItemState
            self.isPoChanged = isPoChanged
            self.purchaseOrderState = purchaseOrderState
            self.orderingVendorCode = orderingVendorCode
        }
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery.PurchaseOrderState {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery {
    public enum PurchaseOrderState: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new = "New"
        case acknowledged = "Acknowledged"
        case closed = "Closed"
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply.ListHeaders {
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

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply.GetHeaders {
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
