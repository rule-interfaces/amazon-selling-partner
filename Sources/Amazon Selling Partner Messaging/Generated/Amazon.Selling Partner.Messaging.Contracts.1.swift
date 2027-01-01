public import Amazon_Selling_Partner_Messaging_Types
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
public import JSON
import JSON_Decimal
public import JSON_Macros

extension AmazonSellingPartnerMessagingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AutomationConfigurations: AutomationConfigurations.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Messaging.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.ListHeaders, Amazon.`Selling Partner`.Messaging.ListAutomationConfigsResponse>
            func create(
                _ query: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.CreateQuery,
                _ request: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Create
            ) async throws(Amazon.`Selling Partner`.Messaging.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.CreateHeaders, Amazon.`Selling Partner`.Messaging.AutomationConfiguration>
            func get(
                automationId: String,
                _ query: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.Messaging.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.GetHeaders, Amazon.`Selling Partner`.Messaging.AutomationConfiguration>
            func update(
                automationId: String,
                _ query: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.UpdateQuery,
                _ request: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Update
            ) async throws(Amazon.`Selling Partner`.Messaging.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.UpdateHeaders, Amazon.`Selling Partner`.Messaging.AutomationConfiguration>
        }
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations: HTTP.Interface {}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "messaging/2026-04-20/automationConfigurations"
        HTTP.Query.form(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Messaging.ListAutomationConfigsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Messaging.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Messaging.ListAutomationConfigsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Messaging.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "messaging/2026-04-20/automationConfigurations"
        HTTP.Query.form(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.CreateQuery.self)
        HTTP.Body.json(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Messaging.AutomationConfiguration.Codec>
            >,
            Amazon.`Selling Partner`.Messaging.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Messaging.AutomationConfiguration.coder)
            ),
            or: Amazon.`Selling Partner`.Messaging.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "messaging/2026-04-20/automationConfigurations"
        \.automationId
        HTTP.Query.form(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Messaging.AutomationConfiguration.Codec>
            >,
            Amazon.`Selling Partner`.Messaging.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Messaging.AutomationConfiguration.coder)
            ),
            or: Amazon.`Selling Partner`.Messaging.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "messaging/2026-04-20/automationConfigurations"
        \.automationId
        HTTP.Query.form(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.UpdateQuery.self)
        HTTP.Body.json(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Messaging.AutomationConfiguration.Codec>
            >,
            Amazon.`Selling Partner`.Messaging.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Messaging.AutomationConfiguration.coder)
            ),
            or: Amazon.`Selling Partner`.Messaging.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations {
    public enum Request {}
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>
        @Named("automationType")
        public var automationType: String?
        @Named("automationSubType")
        public var automationSubType: String?
        @Named("includeMarketplaceAutomations")
        public var includeMarketplaceAutomations: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.ListQuery.IncludeMarketplaceAutomations?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("paginationToken")
        public var paginationToken: String?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>,
            automationType: String? = nil,
            automationSubType: String? = nil,
            includeMarketplaceAutomations: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.ListQuery.IncludeMarketplaceAutomations? = nil,
            pageSize: Int64? = nil,
            paginationToken: String? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.automationType = automationType
            self.automationSubType = automationSubType
            self.includeMarketplaceAutomations = includeMarketplaceAutomations
            self.pageSize = pageSize
            self.paginationToken = paginationToken
        }
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>

        public init(marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>) {
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("automationDisplayName")
        public var automationDisplayName: String
        @Named("automationType")
        public var automationType: String
        @Named("marketplaceAutomations")
        public var marketplaceAutomations: [Amazon.`Selling Partner`.Messaging.MarketplaceAutomation]
        @Named("automationSubType")
        public var automationSubType: String?

        public init(automationDisplayName: String, automationType: String, marketplaceAutomations: [Amazon.`Selling Partner`.Messaging.MarketplaceAutomation], automationSubType: String? = nil) {
            self.automationDisplayName = automationDisplayName
            self.automationType = automationType
            self.marketplaceAutomations = marketplaceAutomations
            self.automationSubType = automationSubType
        }
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>

        public init(marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>) {
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>

        public init(marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>) {
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("automationDisplayName")
        public var automationDisplayName: String
        @Named("automationStatus")
        public var automationStatus: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Update.AutomationStatus
        @Named("marketplaceAutomations")
        public var marketplaceAutomations: [Amazon.`Selling Partner`.Messaging.MarketplaceAutomation]

        public init(
            automationDisplayName: String,
            automationStatus: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Update.AutomationStatus,
            marketplaceAutomations: [Amazon.`Selling Partner`.Messaging.MarketplaceAutomation]
        ) {
            self.automationDisplayName = automationDisplayName
            self.automationStatus = automationStatus
            self.marketplaceAutomations = marketplaceAutomations
        }
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations {
    public enum Reply {}
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.ListQuery.IncludeMarketplaceAutomations {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.ListQuery {
    public enum IncludeMarketplaceAutomations: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true` = "TRUE"
        case `false` = "FALSE"
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.ListHeaders {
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

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.CreateHeaders {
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

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.GetHeaders {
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

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Update.AutomationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DEACTIVATED": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deactivated: "DEACTIVATED"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Update {
    public enum AutomationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case other(String)
    }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.UpdateHeaders {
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
