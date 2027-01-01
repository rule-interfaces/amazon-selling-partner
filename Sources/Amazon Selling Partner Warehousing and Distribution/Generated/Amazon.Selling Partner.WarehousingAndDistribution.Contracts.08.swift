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
    public struct OutboundOrders: OutboundOrders.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ListHeaders, Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundListing>
            func create(
                _ request: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Create
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.CreateHeaders,
                    Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrderReference
                >
            func get(
                orderId: String
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.GetHeaders, Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrder>
            func update(
                orderId: String,
                _ request: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Update
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.UpdateHeaders,
                    Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrderReference
                >
            func confirm(
                orderId: String
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ConfirmHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders: HTTP.Interface {}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "awd/2024-05-09/outboundOrders"
        HTTP.Query.form(AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundListing.Codec>
            >,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundListing.coder)
            ),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "awd/2024-05-09/outboundOrders"
        HTTP.Body.json(AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrderReference.Codec>
            >,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrderReference.coder)
            ),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "awd/2024-05-09/outboundOrders"
        \.orderId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrder.Codec>
            >,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrder.coder)
            ),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "awd/2024-05-09/outboundOrders"
        \.orderId
        HTTP.Body.json(AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrderReference.Codec>
            >,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrderReference.coder)
            ),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Confirm: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "awd/2024-05-09/outboundOrders"
        \.orderId
        "confirmation"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ConfirmHeaders>, HTTP.Reply.Nothing>,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ConfirmHeaders.self), HTTP.Reply.Nothing()),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders {
    public enum Request {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("updatedAfter")
        public var updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedBefore")
        public var updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.ListQuery.SortOrder?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.ListQuery.SortOrder? = nil,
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

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("orderPreferences")
        public var orderPreferences: [Amazon.`Selling Partner`.WarehousingAndDistribution.OrderAttribute]?
        @Named("packagesToOutbound")
        public var packagesToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]?
        @Named("productsToOutbound")
        public var productsToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]?

        public init(
            orderPreferences: [Amazon.`Selling Partner`.WarehousingAndDistribution.OrderAttribute]? = nil,
            packagesToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
            productsToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil
        ) {
            self.orderPreferences = orderPreferences
            self.packagesToOutbound = packagesToOutbound
            self.productsToOutbound = productsToOutbound
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("orderStatus")
        public var orderStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Update.OrderStatus
        @Named("outboundShipments")
        public var outboundShipments: [Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundShipment]
        @Named("confirmedOn")
        public var confirmedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("eligiblePackagesToOutbound")
        public var eligiblePackagesToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]?
        @Named("eligibleProductsToOutbound")
        public var eligibleProductsToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]?
        @Named("executionErrors")
        public var executionErrors: [Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundExecutionError]?
        @Named("orderPreferences")
        public var orderPreferences: [Amazon.`Selling Partner`.WarehousingAndDistribution.OrderAttribute]?
        @Named("packagesToOutbound")
        public var packagesToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]?
        @Named("productsToOutbound")
        public var productsToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]?
        @Named("shippedOutboundPackages")
        public var shippedOutboundPackages: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]?
        @Named("shippedOutboundProducts")
        public var shippedOutboundProducts: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            orderId: String,
            orderStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Update.OrderStatus,
            outboundShipments: [Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundShipment],
            confirmedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eligiblePackagesToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
            eligibleProductsToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil,
            executionErrors: [Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundExecutionError]? = nil,
            orderPreferences: [Amazon.`Selling Partner`.WarehousingAndDistribution.OrderAttribute]? = nil,
            packagesToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
            productsToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil,
            shippedOutboundPackages: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
            shippedOutboundProducts: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.orderId = orderId
            self.orderStatus = orderStatus
            self.outboundShipments = outboundShipments
            self.confirmedOn = confirmedOn
            self.createdAt = createdAt
            self.eligiblePackagesToOutbound = eligiblePackagesToOutbound
            self.eligibleProductsToOutbound = eligibleProductsToOutbound
            self.executionErrors = executionErrors
            self.orderPreferences = orderPreferences
            self.packagesToOutbound = packagesToOutbound
            self.productsToOutbound = productsToOutbound
            self.shippedOutboundPackages = shippedOutboundPackages
            self.shippedOutboundProducts = shippedOutboundProducts
            self.updatedAt = updatedAt
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders {
    public enum Reply {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(location: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.location = location
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply {
    public struct ConfirmHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending = "ASCENDING"
        case descending = "DESCENDING"
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ListHeaders {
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

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.CreateHeaders {
    public static var names: [String] { ["location", "x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location, xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(location: location, xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var location: String?
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(location: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.location = location
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.GetHeaders {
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

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Update.OrderStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONFIRMED": .confirmed
            case "DRAFT": .draft
            case "ELIGIBLE": .eligible
            case "EXECUTING": .executing
            case "FAILURE": .failure
            case "INELIGIBLE": .ineligible
            case "INVENTORY_OUTBOUND": .inventoryOutbound
            case "SUCCESS": .success
            case "VALIDATING": .validating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .confirmed: "CONFIRMED"
        case .draft: "DRAFT"
        case .eligible: "ELIGIBLE"
        case .executing: "EXECUTING"
        case .failure: "FAILURE"
        case .ineligible: "INELIGIBLE"
        case .inventoryOutbound: "INVENTORY_OUTBOUND"
        case .success: "SUCCESS"
        case .validating: "VALIDATING"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Update {
    public enum OrderStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirmed
        case draft
        case eligible
        case executing
        case failure
        case ineligible
        case inventoryOutbound
        case success
        case validating
        case other(String)
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.UpdateHeaders {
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

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ConfirmHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ConfirmHeaders {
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
