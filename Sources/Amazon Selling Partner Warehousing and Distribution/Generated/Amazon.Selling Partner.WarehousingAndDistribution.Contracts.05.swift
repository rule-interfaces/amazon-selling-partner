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
import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InboundShipments: InboundShipments.Interface, Sendable {
        public protocol Interface {
            var labels: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels { get }
            var labelPageTypes: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.LabelPageTypes { get }
            var transport: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport { get }
            func get(
                shipmentId: String,
                _ query: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply.GetHeaders,
                    Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipment
                >
            func list(
                _ query: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply.ListHeaders,
                    Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentListing
                >
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments: HTTP.Interface {}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "awd/2024-05-09/inboundShipments"
        \.shipmentId
        HTTP.Query.form(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipment.Codec>
            >,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipment.coder)
            ),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "awd/2024-05-09/inboundShipments"
        HTTP.Query.form(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentListing.Codec>
            >,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentListing.coder)
            ),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments {
    public enum Request {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("skuQuantities")
        public var skuQuantities: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.GetQuery.SkuQuantities?

        public init(skuQuantities: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.GetQuery.SkuQuantities? = nil) {
            self.skuQuantities = skuQuantities
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("sortBy")
        public var sortBy: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.SortBy?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.SortOrder?
        @Named("shipmentStatus")
        public var shipmentStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.ShipmentStatus?
        @Named("updatedAfter")
        public var updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedBefore")
        public var updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            sortBy: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.SortBy? = nil,
            sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.SortOrder? = nil,
            shipmentStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.ShipmentStatus? = nil,
            updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil
        ) {
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.shipmentStatus = shipmentStatus
            self.updatedAfter = updatedAfter
            self.updatedBefore = updatedBefore
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments {
    public enum Reply {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.GetQuery.SkuQuantities {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.GetQuery {
    public enum SkuQuantities: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case show = "SHOW"
        case hide = "HIDE"
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply.GetHeaders {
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

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.ShipmentStatus {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case updatedAt = "UPDATED_AT"
        case createdAt = "CREATED_AT"
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending = "ASCENDING"
        case descending = "DESCENDING"
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery {
    public enum ShipmentStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created = "CREATED"
        case shipped = "SHIPPED"
        case inTransit = "IN_TRANSIT"
        case receiving = "RECEIVING"
        case delivered = "DELIVERED"
        case closed = "CLOSED"
        case cancelled = "CANCELLED"
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply.ListHeaders {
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
