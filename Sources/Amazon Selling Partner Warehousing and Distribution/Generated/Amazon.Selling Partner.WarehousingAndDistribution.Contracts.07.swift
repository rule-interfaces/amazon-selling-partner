public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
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

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inventory: Inventory.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Reply.ListHeaders, Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryListing>
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory: HTTP.Interface {}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "awd/2024-05-09/inventory"
        HTTP.Query.form(AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryListing.Codec>
            >,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryListing.coder)
            ),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory {
    public enum Request {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var sku: String?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery.SortOrder?
        public var details: AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery.Details?
        @Named("nextToken")
        public var nextToken: String?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(
            sku: String? = nil,
            sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery.SortOrder? = nil,
            details: AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery.Details? = nil,
            nextToken: String? = nil,
            maxResults: Int32? = nil
        ) {
            self.sku = sku
            self.sortOrder = sortOrder
            self.details = details
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory {
    public enum Reply {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery.Details {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending = "ASCENDING"
        case descending = "DESCENDING"
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery {
    public enum Details: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case show = "SHOW"
        case hide = "HIDE"
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Reply.ListHeaders {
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
