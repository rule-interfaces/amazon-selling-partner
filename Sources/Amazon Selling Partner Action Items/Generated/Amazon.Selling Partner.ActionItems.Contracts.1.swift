public import Amazon_Selling_Partner_Action_Items_Types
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

extension AmazonSellingPartnerActionItemsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.ActionItems.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerActionItemsContracts.API.Items.Reply.ListHeaders, Amazon.`Selling Partner`.ActionItems.ListActionItemsResponse>
            func get(
                actionItemId: String,
                _ query: AmazonSellingPartnerActionItemsContracts.API.Items.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.ActionItems.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerActionItemsContracts.API.Items.Reply.GetHeaders, Amazon.`Selling Partner`.ActionItems.GetActionItemResponse>
            func dismiss(
                actionItemId: String,
                _ request: AmazonSellingPartnerActionItemsContracts.API.Items.Request.Dismiss
            ) async throws(Amazon.`Selling Partner`.ActionItems.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerActionItemsContracts.API.Items.Reply.DismissHeaders, Amazon.`Selling Partner`.ActionItems.DismissActionItemResponse>
        }
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items: HTTP.Interface {}

extension AmazonSellingPartnerActionItemsContracts.API.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "actionItems/2026-06-01/items"
        HTTP.Query.form(AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerActionItemsContracts.API.Items.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ActionItems.ListActionItemsResponse.Codec>
            >,
            Amazon.`Selling Partner`.ActionItems.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerActionItemsContracts.API.Items.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ActionItems.ListActionItemsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ActionItems.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "actionItems/2026-06-01/items"
        \.actionItemId
        HTTP.Query.form(AmazonSellingPartnerActionItemsContracts.API.Items.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerActionItemsContracts.API.Items.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ActionItems.GetActionItemResponse.Codec>
            >,
            Amazon.`Selling Partner`.ActionItems.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerActionItemsContracts.API.Items.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ActionItems.GetActionItemResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ActionItems.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Dismiss: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "actionItems/2026-06-01/items"
        \.actionItemId
        "dismissals"
        HTTP.Body.json(AmazonSellingPartnerActionItemsContracts.API.Items.Request.Dismiss.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerActionItemsContracts.API.Items.Reply.DismissHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ActionItems.DismissActionItemResponse.Codec>
            >,
            Amazon.`Selling Partner`.ActionItems.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerActionItemsContracts.API.Items.Reply.DismissHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ActionItems.DismissActionItemResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ActionItems.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items {
    public enum Request {}
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var statuses: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.Statuses>?
        public var classifications: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.Classifications>?
        @Named("typeDefinitionIds")
        public var typeDefinitionIds: Amazon.`Selling Partner`.ActionItems.Joined<String>?
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.ActionItems.Joined<String>?
        @Named("updatedAfter")
        public var updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedBefore")
        public var updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.IncludedData>?
        @Named("sortBy")
        public var sortBy: AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.SortBy?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.SortOrder?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        public var locale: String?

        public init(
            statuses: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.Statuses>? = nil,
            classifications: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.Classifications>? = nil,
            typeDefinitionIds: Amazon.`Selling Partner`.ActionItems.Joined<String>? = nil,
            marketplaceIds: Amazon.`Selling Partner`.ActionItems.Joined<String>? = nil,
            updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            includedData: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.IncludedData>? = nil,
            sortBy: AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.SortBy? = nil,
            sortOrder: AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.SortOrder? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            locale: String? = nil
        ) {
            self.statuses = statuses
            self.classifications = classifications
            self.typeDefinitionIds = typeDefinitionIds
            self.marketplaceIds = marketplaceIds
            self.updatedAfter = updatedAfter
            self.updatedBefore = updatedBefore
            self.includedData = includedData
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.locale = locale
        }
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.GetQuery.IncludedData>?

        public init(locale: String? = nil, includedData: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.GetQuery.IncludedData>? = nil) {
            self.locale = locale
            self.includedData = includedData
        }
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dismiss: Hashable, Sendable, JSON.Coded {
        public var reason: Amazon.`Selling Partner`.ActionItems.DismissalReason?

        public init(reason: Amazon.`Selling Partner`.ActionItems.DismissalReason? = nil) {
            self.reason = reason
        }
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items {
    public enum Reply {}
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Reply {
    public struct DismissHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.Statuses {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.Classifications {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery {
    public enum Statuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pendingSellingPartner = "PENDING_SELLING_PARTNER"
        case automatable = "AUTOMATABLE"
        case dismissable = "DISMISSABLE"
        case snoozable = "SNOOZABLE"
        case dismissed = "DISMISSED"
        case snoozed = "SNOOZED"
        case overdue = "OVERDUE"
        case actioned = "ACTIONED"
        case resolved = "RESOLVED"
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery {
    public enum Classifications: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case issue = "ISSUE"
        case recommendation = "RECOMMENDATION"
        case task = "TASK"
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case impacts
        case resolutions
        case references
        case refinements
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lastUpdatedDate
        case recommended
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Reply.ListHeaders {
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

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request.GetQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Request.GetQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case impacts
        case resolutions
        case references
    }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Reply.GetHeaders {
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

extension AmazonSellingPartnerActionItemsContracts.API.Items.Reply.DismissHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerActionItemsContracts.API.Items.Reply.DismissHeaders {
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
