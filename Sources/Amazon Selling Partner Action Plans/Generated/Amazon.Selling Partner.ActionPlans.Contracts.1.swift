public import Amazon_Selling_Partner_Action_Plans_Types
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

extension AmazonSellingPartnerActionPlansContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plans: Plans.Interface, Sendable {
        public protocol Interface {
            func get(
                actionPlanId: String,
                _ query: AmazonSellingPartnerActionPlansContracts.API.Plans.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.ActionPlans.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.GetHeaders, Amazon.`Selling Partner`.ActionPlans.GetActionPlanResponse>
            func list(
                _ query: AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.ActionPlans.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.ListHeaders, Amazon.`Selling Partner`.ActionPlans.ListActionPlansResponse>
            func create(
                _ query: AmazonSellingPartnerActionPlansContracts.API.Plans.Request.CreateQuery,
                _ request: AmazonSellingPartnerActionPlansContracts.API.Plans.Request.Create
            ) async throws(Amazon.`Selling Partner`.ActionPlans.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.CreateHeaders, Amazon.`Selling Partner`.ActionPlans.GetActionPlanResponse>
        }
    }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans: HTTP.Interface {}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "actionPlans/2026-06-01/plans"
        \.actionPlanId
        HTTP.Query.form(AmazonSellingPartnerActionPlansContracts.API.Plans.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ActionPlans.GetActionPlanResponse.Codec>
            >,
            Amazon.`Selling Partner`.ActionPlans.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ActionPlans.GetActionPlanResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ActionPlans.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "actionPlans/2026-06-01/plans"
        HTTP.Query.form(AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ActionPlans.ListActionPlansResponse.Codec>
            >,
            Amazon.`Selling Partner`.ActionPlans.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ActionPlans.ListActionPlansResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ActionPlans.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "actionPlans/2026-06-01/plans"
        HTTP.Query.form(AmazonSellingPartnerActionPlansContracts.API.Plans.Request.CreateQuery.self)
        HTTP.Body.json(AmazonSellingPartnerActionPlansContracts.API.Plans.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ActionPlans.GetActionPlanResponse.Codec>
            >,
            Amazon.`Selling Partner`.ActionPlans.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ActionPlans.GetActionPlanResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ActionPlans.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans {
    public enum Request {}
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.ActionPlans.Joined<String>?

        public init(locale: String? = nil, includedData: Amazon.`Selling Partner`.ActionPlans.Joined<String>? = nil) {
            self.locale = locale
            self.includedData = includedData
        }
    }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var statuses: Amazon.`Selling Partner`.ActionPlans.Joined<AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery.Statuses>?
        @Named("planTemplateIds")
        public var planTemplateIds: Amazon.`Selling Partner`.ActionPlans.Joined<String>?
        @Named("actionItemIds")
        public var actionItemIds: Amazon.`Selling Partner`.ActionPlans.Joined<String>?
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        public var locale: String?
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.ActionPlans.Joined<AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery.IncludedData>?

        public init(
            statuses: Amazon.`Selling Partner`.ActionPlans.Joined<AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery.Statuses>? = nil,
            planTemplateIds: Amazon.`Selling Partner`.ActionPlans.Joined<String>? = nil,
            actionItemIds: Amazon.`Selling Partner`.ActionPlans.Joined<String>? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            locale: String? = nil,
            includedData: Amazon.`Selling Partner`.ActionPlans.Joined<AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery.IncludedData>? = nil
        ) {
            self.statuses = statuses
            self.planTemplateIds = planTemplateIds
            self.actionItemIds = actionItemIds
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.locale = locale
            self.includedData = includedData
        }
    }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var mode: String?
        public var locale: String?

        public init(mode: String? = nil, locale: String? = nil) {
            self.mode = mode
            self.locale = locale
        }
    }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("planTemplateId")
        public var planTemplateId: String
        @Named("actionItem")
        public var actionItem: Amazon.`Selling Partner`.ActionPlans.ActionItemResolutionReference?
        public var inputs: [String: Amazon.`Selling Partner`.ActionPlans.InputValue]?

        public init(
            planTemplateId: String,
            actionItem: Amazon.`Selling Partner`.ActionPlans.ActionItemResolutionReference? = nil,
            inputs: [String: Amazon.`Selling Partner`.ActionPlans.InputValue]? = nil
        ) {
            self.planTemplateId = planTemplateId
            self.actionItem = actionItem
            self.inputs = inputs
        }
    }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans {
    public enum Reply {}
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.GetHeaders {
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

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery.Statuses {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery {
    public enum Statuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft = "DRAFT"
        case pendingSellingPartner = "PENDING_SELLING_PARTNER"
        case processing = "PROCESSING"
        case done = "DONE"
        case cancelled = "CANCELLED"
        case partial = "PARTIAL"
    }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case steps
        case refinements
    }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.ListHeaders {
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

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.CreateHeaders {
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
