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
    public struct ShipmentItems: ShipmentItems.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.FulfillmentInboundV0.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Reply.ListHeaders, Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentItemsResponse>
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fba/inbound/v0/shipmentItems"
        HTTP.Query.form(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentItemsResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInboundV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentItemsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInboundV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("QueryType")
        public var queryType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Request.ListQuery.QueryType
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("LastUpdatedAfter")
        public var lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("LastUpdatedBefore")
        public var lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("NextToken")
        public var nextToken: String?

        public init(
            queryType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Request.ListQuery.QueryType,
            marketplaceId: String,
            lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextToken: String? = nil
        ) {
            self.queryType = queryType
            self.marketplaceId = marketplaceId
            self.lastUpdatedAfter = lastUpdatedAfter
            self.lastUpdatedBefore = lastUpdatedBefore
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Request.ListQuery.QueryType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Request.ListQuery {
    public enum QueryType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dateRange = "DATE_RANGE"
        case nextToken = "NEXT_TOKEN"
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Reply.ListHeaders {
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
