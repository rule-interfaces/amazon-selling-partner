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
import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomerInvoices: CustomerInvoices.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply.ListHeaders,
                    Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetCustomerInvoicesResponse
                >
            func get(
                purchaseOrderNumber: String
            ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply.GetHeaders,
                    Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetCustomerInvoiceResponse
                >
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices: HTTP.Interface {}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vendor/directFulfillment/shipping/v1/customerInvoices"
        HTTP.Query.form(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetCustomerInvoicesResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetCustomerInvoicesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vendor/directFulfillment/shipping/v1/customerInvoices"
        \.purchaseOrderNumber
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetCustomerInvoiceResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetCustomerInvoiceResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices {
    public enum Request {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Request {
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
        public var sortOrder: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Request.ListQuery.SortOrder?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            shipFromPartyId: String? = nil,
            limit: Int64? = nil,
            sortOrder: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Request.ListQuery.SortOrder? = nil,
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

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply.ListHeaders {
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

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply.GetHeaders {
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
