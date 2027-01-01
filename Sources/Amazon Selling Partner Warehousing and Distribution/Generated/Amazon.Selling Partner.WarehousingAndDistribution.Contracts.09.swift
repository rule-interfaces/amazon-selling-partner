public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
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

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReplenishmentOrders: ReplenishmentOrders.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.ListHeaders,
                    Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrderListing
                >
            func create(
                _ request: AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.Create
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.CreateHeaders,
                    Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrderReference
                >
            func get(
                orderId: String
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.GetHeaders,
                    Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrder
                >
            func confirm(
                orderId: String
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.ConfirmHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders: HTTP.Interface {}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "awd/2024-05-09/replenishmentOrders"
        HTTP.Query.form(AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrderListing.Codec>
            >,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrderListing.coder)
            ),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "awd/2024-05-09/replenishmentOrders"
        HTTP.Body.json(AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrderReference.Codec>
            >,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrderReference.coder)
            ),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "awd/2024-05-09/replenishmentOrders"
        \.orderId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrder.Codec>
            >,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrder.coder)
            ),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Confirm: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "awd/2024-05-09/replenishmentOrders"
        \.orderId
        "confirmation"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.ConfirmHeaders>, HTTP.Reply.Nothing>,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.ConfirmHeaders.self), HTTP.Reply.Nothing()),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders {
    public enum Request {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("updatedAfter")
        public var updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedBefore")
        public var updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.ListQuery.SortOrder?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.ListQuery.SortOrder? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil
        ) {
            self.updatedAfter = updatedAfter
            self.updatedBefore = updatedBefore
            self.sortOrder = sortOrder
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var preferences: Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentPreferences?
        public var products: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionProduct]?

        public init(
            preferences: Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentPreferences? = nil,
            products: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionProduct]? = nil
        ) {
            self.preferences = preferences
            self.products = products
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders {
    public enum Reply {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply {
    public struct ConfirmHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending = "ASCENDING"
        case descending = "DESCENDING"
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.ListHeaders {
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

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.CreateHeaders {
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

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.GetHeaders {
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

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.ConfirmHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.ConfirmHeaders {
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
