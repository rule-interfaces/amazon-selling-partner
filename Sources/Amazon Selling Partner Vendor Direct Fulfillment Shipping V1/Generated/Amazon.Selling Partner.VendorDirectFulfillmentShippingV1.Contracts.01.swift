public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_V1_Types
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

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShippingLabels: ShippingLabels.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.ListHeaders,
                    Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetShippingLabelListResponse
                >
            func submit(
                _ request: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Request.Submit
            ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.SubmitHeaders,
                    Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.SubmitShippingLabelsResponse
                >
            func get(
                purchaseOrderNumber: String
            ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.GetHeaders,
                    Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetShippingLabelResponse
                >
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels: HTTP.Interface {}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vendor/directFulfillment/shipping/v1/shippingLabels"
        HTTP.Query.form(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetShippingLabelListResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetShippingLabelListResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vendor/directFulfillment/shipping/v1/shippingLabels"
        HTTP.Body.json(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Request.Submit.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.SubmitHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.SubmitShippingLabelsResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.SubmitHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.SubmitShippingLabelsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vendor/directFulfillment/shipping/v1/shippingLabels"
        \.purchaseOrderNumber
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetShippingLabelResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetShippingLabelResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels {
    public enum Request {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("shipFromPartyId")
        public var shipFromPartyId: String?
        public var limit: Int64?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Request.ListQuery.SortOrder?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            shipFromPartyId: String? = nil,
            limit: Int64? = nil,
            sortOrder: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Request.ListQuery.SortOrder? = nil,
            nextToken: String? = nil
        ) {
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.shipFromPartyId = shipFromPartyId
            self.limit = limit
            self.sortOrder = sortOrder
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        @Named("shippingLabelRequests")
        public var shippingLabelRequests: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShippingLabelRequest]?

        public init(shippingLabelRequests: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShippingLabelRequest]? = nil) {
            self.shippingLabelRequests = shippingLabelRequests
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply {
    public struct SubmitHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.ListHeaders {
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

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.SubmitHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.SubmitHeaders {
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

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.GetHeaders {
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
