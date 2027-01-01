public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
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
import JSON
import JSON_Decimal

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Boxes: Boxes.Interface, Sendable {
        public protocol Interface {
            func list(
                inboundPlanId: String,
                packingGroupId: String,
                _ query: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.Reply.ListHeaders,
                    Amazon.`Selling Partner`.FulfillmentInbound.ListPackingGroupBoxesResponse
                >
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inbound/fba/2024-03-20/inboundPlans"
        \.inboundPlanId
        "packingGroups"
        \.packingGroupId
        "boxes"
        HTTP.Query.form(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInbound.ListPackingGroupBoxesResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInbound.ListPackingGroupBoxesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("paginationToken")
        public var paginationToken: String?

        public init(pageSize: Int64? = nil, paginationToken: String? = nil) {
            self.pageSize = pageSize
            self.paginationToken = paginationToken
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}
