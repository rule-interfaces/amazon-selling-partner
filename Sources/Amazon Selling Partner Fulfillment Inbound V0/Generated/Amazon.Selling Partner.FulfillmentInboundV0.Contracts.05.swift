public import Amazon_Selling_Partner_Fulfillment_Inbound_V0_Types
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

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shipments: Shipments.Interface, Sendable {
        public protocol Interface {
            var labels: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels { get }
            var billOfLading: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.BillOfLading { get }
            var items: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Items { get }
            func list(
                _ query: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.FulfillmentInboundV0.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Reply.ListHeaders, Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentsResponse>
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fba/inbound/v0/shipments"
        HTTP.Query.form(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentsResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInboundV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInboundV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("QueryType")
        public var queryType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery.QueryType
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("ShipmentStatusList")
        public var shipmentStatusList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery.ShipmentStatusList>?
        @Named("ShipmentIdList")
        public var shipmentIdList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>?
        @Named("LastUpdatedAfter")
        public var lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("LastUpdatedBefore")
        public var lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("NextToken")
        public var nextToken: String?

        public init(
            queryType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery.QueryType,
            marketplaceId: String,
            shipmentStatusList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery.ShipmentStatusList>? = nil,
            shipmentIdList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>? = nil,
            lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextToken: String? = nil
        ) {
            self.queryType = queryType
            self.marketplaceId = marketplaceId
            self.shipmentStatusList = shipmentStatusList
            self.shipmentIdList = shipmentIdList
            self.lastUpdatedAfter = lastUpdatedAfter
            self.lastUpdatedBefore = lastUpdatedBefore
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery.ShipmentStatusList {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery.QueryType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery {
    public enum ShipmentStatusList: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case working = "WORKING"
        case readyToShip = "READY_TO_SHIP"
        case shipped = "SHIPPED"
        case receiving = "RECEIVING"
        case cancelled = "CANCELLED"
        case deleted = "DELETED"
        case closed = "CLOSED"
        case error = "ERROR"
        case inTransit = "IN_TRANSIT"
        case delivered = "DELIVERED"
        case checkedIn = "CHECKED_IN"
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery {
    public enum QueryType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case shipment = "SHIPMENT"
        case dateRange = "DATE_RANGE"
        case nextToken = "NEXT_TOKEN"
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Reply.ListHeaders {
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
