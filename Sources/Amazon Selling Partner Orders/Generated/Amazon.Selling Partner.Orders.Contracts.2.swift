public import Amazon_Selling_Partner_Orders_Types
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

extension AmazonSellingPartnerOrdersContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var cancellation: AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation { get }
            func list(
                _ query: AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Orders.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerOrdersContracts.API.Orders.Reply.ListHeaders, Amazon.`Selling Partner`.Orders.SearchOrdersResponse>
            func get(
                orderId: String,
                _ query: AmazonSellingPartnerOrdersContracts.API.Orders.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.Orders.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerOrdersContracts.API.Orders.Reply.GetHeaders, Amazon.`Selling Partner`.Orders.GetOrderResponse>
        }
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders: HTTP.Interface {}

extension AmazonSellingPartnerOrdersContracts.API.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orders/2026-01-01/orders"
        HTTP.Query.form(AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerOrdersContracts.API.Orders.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Orders.SearchOrdersResponse.Codec>
            >,
            Amazon.`Selling Partner`.Orders.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerOrdersContracts.API.Orders.Reply.ListHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Orders.SearchOrdersResponse.coder)),
            or: Amazon.`Selling Partner`.Orders.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orders/2026-01-01/orders"
        \.orderId
        HTTP.Query.form(AmazonSellingPartnerOrdersContracts.API.Orders.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerOrdersContracts.API.Orders.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Orders.GetOrderResponse.Codec>
            >,
            Amazon.`Selling Partner`.Orders.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerOrdersContracts.API.Orders.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Orders.GetOrderResponse.coder)),
            or: Amazon.`Selling Partner`.Orders.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders {
    public enum Request {}
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedAfter")
        public var lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedBefore")
        public var lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("fulfillmentStatuses")
        public var fulfillmentStatuses: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfillmentStatuses>?
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Orders.Joined<String>?
        @Named("fulfilledBy")
        public var fulfilledBy: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfilledBy>?
        @Named("maxResultsPerPage")
        public var maxResultsPerPage: Int64?
        @Named("paginationToken")
        public var paginationToken: String?
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.IncludedData>?

        public init(
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fulfillmentStatuses: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfillmentStatuses>? = nil,
            marketplaceIds: Amazon.`Selling Partner`.Orders.Joined<String>? = nil,
            fulfilledBy: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfilledBy>? = nil,
            maxResultsPerPage: Int64? = nil,
            paginationToken: String? = nil,
            includedData: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.IncludedData>? = nil
        ) {
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.lastUpdatedAfter = lastUpdatedAfter
            self.lastUpdatedBefore = lastUpdatedBefore
            self.fulfillmentStatuses = fulfillmentStatuses
            self.marketplaceIds = marketplaceIds
            self.fulfilledBy = fulfilledBy
            self.maxResultsPerPage = maxResultsPerPage
            self.paginationToken = paginationToken
            self.includedData = includedData
        }
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.GetQuery.IncludedData>?

        public init(includedData: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.GetQuery.IncludedData>? = nil) {
            self.includedData = includedData
        }
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders {
    public enum Reply {}
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfillmentStatuses {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfilledBy {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery {
    public enum FulfillmentStatuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pendingAvailability = "PENDING_AVAILABILITY"
        case pending = "PENDING"
        case unshipped = "UNSHIPPED"
        case partiallyShipped = "PARTIALLY_SHIPPED"
        case shipped = "SHIPPED"
        case cancelled = "CANCELLED"
        case unfulfillable = "UNFULFILLABLE"
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery {
    public enum FulfilledBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case merchant = "MERCHANT"
        case amazon = "AMAZON"
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case buyer = "BUYER"
        case recipient = "RECIPIENT"
        case proceeds = "PROCEEDS"
        case expense = "EXPENSE"
        case promotion = "PROMOTION"
        case cancellation = "CANCELLATION"
        case fulfillment = "FULFILLMENT"
        case packages = "PACKAGES"
        case tax = "TAX"
        case payment = "PAYMENT"
        case fulfillmentOrders = "FULFILLMENT_ORDERS"
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Reply.ListHeaders {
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

extension AmazonSellingPartnerOrdersContracts.API.Orders.Request.GetQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Request.GetQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case buyer = "BUYER"
        case recipient = "RECIPIENT"
        case proceeds = "PROCEEDS"
        case expense = "EXPENSE"
        case promotion = "PROMOTION"
        case cancellation = "CANCELLATION"
        case fulfillment = "FULFILLMENT"
        case packages = "PACKAGES"
        case tax = "TAX"
        case payment = "PAYMENT"
        case fulfillmentOrders = "FULFILLMENT_ORDERS"
    }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerOrdersContracts.API.Orders.Reply.GetHeaders {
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
