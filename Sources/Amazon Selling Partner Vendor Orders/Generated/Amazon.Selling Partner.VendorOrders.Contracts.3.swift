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
    public struct PurchaseOrdersStatus: PurchaseOrdersStatus.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.VendorOrders.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Reply.ListHeaders, Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrdersStatusResponse>
        }
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus: HTTP.Interface {}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vendor/orders/v1/purchaseOrdersStatus"
        HTTP.Query.form(AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrdersStatusResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorOrders.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrdersStatusResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorOrders.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus {
    public enum Request {}
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.SortOrder?
        @Named("nextToken")
        public var nextToken: String?
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAfter")
        public var updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedBefore")
        public var updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String?
        @Named("purchaseOrderStatus")
        public var purchaseOrderStatus: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.PurchaseOrderStatus?
        @Named("itemConfirmationStatus")
        public var itemConfirmationStatus: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.ItemConfirmationStatus?
        @Named("itemReceiveStatus")
        public var itemReceiveStatus: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.ItemReceiveStatus?
        @Named("orderingVendorCode")
        public var orderingVendorCode: String?
        @Named("shipToPartyId")
        public var shipToPartyId: String?

        public init(
            limit: Int64? = nil,
            sortOrder: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.SortOrder? = nil,
            nextToken: String? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            purchaseOrderNumber: String? = nil,
            purchaseOrderStatus: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.PurchaseOrderStatus? = nil,
            itemConfirmationStatus: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.ItemConfirmationStatus? = nil,
            itemReceiveStatus: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.ItemReceiveStatus? = nil,
            orderingVendorCode: String? = nil,
            shipToPartyId: String? = nil
        ) {
            self.limit = limit
            self.sortOrder = sortOrder
            self.nextToken = nextToken
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.updatedAfter = updatedAfter
            self.updatedBefore = updatedBefore
            self.purchaseOrderNumber = purchaseOrderNumber
            self.purchaseOrderStatus = purchaseOrderStatus
            self.itemConfirmationStatus = itemConfirmationStatus
            self.itemReceiveStatus = itemReceiveStatus
            self.orderingVendorCode = orderingVendorCode
            self.shipToPartyId = shipToPartyId
        }
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.PurchaseOrderStatus {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.ItemConfirmationStatus {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.ItemReceiveStatus {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery {
    public enum PurchaseOrderStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open = "OPEN"
        case closed = "CLOSED"
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery {
    public enum ItemConfirmationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accepted = "ACCEPTED"
        case partiallyAccepted = "PARTIALLY_ACCEPTED"
        case rejected = "REJECTED"
        case unconfirmed = "UNCONFIRMED"
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery {
    public enum ItemReceiveStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notReceived = "NOT_RECEIVED"
        case partiallyReceived = "PARTIALLY_RECEIVED"
        case received = "RECEIVED"
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Reply.ListHeaders {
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
