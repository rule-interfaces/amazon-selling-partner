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
public import JSON
import JSON_Decimal
public import JSON_Macros

extension AmazonSellingPartnerFulfillmentInboundContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InboundPlans: InboundPlans.Interface, Sendable {
        public protocol Interface {
            var boxes: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Boxes { get }
            var cancellation: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Cancellation { get }
            var items: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Items { get }
            var name: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Name { get }
            var packingGroups: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups { get }
            var packingOptions: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingOptions { get }
            var pallets: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Pallets { get }
            var placementOptions: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions { get }
            var shipments: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments { get }
            var transportationOptions: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions { get }
            func list(
                _ query: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.ListHeaders, Amazon.`Selling Partner`.FulfillmentInbound.ListInboundPlansResponse>
            func create(
                _ request: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.Create
            ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.CreateHeaders, Amazon.`Selling Partner`.FulfillmentInbound.CreateInboundPlanResponse>
            func get(
                inboundPlanId: String
            ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.GetHeaders, Amazon.`Selling Partner`.FulfillmentInbound.InboundPlan>
            func setPackingInformation(
                inboundPlanId: String,
                _ request: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.SetPackingInformation
            ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.SetPackingInformationHeaders,
                    Amazon.`Selling Partner`.FulfillmentInbound.SetPackingInformationResponse
                >
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inbound/fba/2024-03-20/inboundPlans"
        HTTP.Query.form(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInbound.ListInboundPlansResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInbound.ListInboundPlansResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "inbound/fba/2024-03-20/inboundPlans"
        HTTP.Body.json(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInbound.CreateInboundPlanResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInbound.CreateInboundPlanResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inbound/fba/2024-03-20/inboundPlans"
        \.inboundPlanId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInbound.InboundPlan.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInbound.InboundPlan.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.SetPackingInformation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "inbound/fba/2024-03-20/inboundPlans"
        \.inboundPlanId
        "packingInformation"
        HTTP.Body.json(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.SetPackingInformation.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.SetPackingInformationHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInbound.SetPackingInformationResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.SetPackingInformationHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInbound.SetPackingInformationResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("paginationToken")
        public var paginationToken: String?
        public var status: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.Status?
        @Named("sortBy")
        public var sortBy: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.SortBy?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.SortOrder?

        public init(
            pageSize: Int64? = nil,
            paginationToken: String? = nil,
            status: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.Status? = nil,
            sortBy: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.SortBy? = nil,
            sortOrder: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.SortOrder? = nil
        ) {
            self.pageSize = pageSize
            self.paginationToken = paginationToken
            self.status = status
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("destinationMarketplaces")
        public var destinationMarketplaces: [String]
        public var items: [Amazon.`Selling Partner`.FulfillmentInbound.ItemInput]
        @Named("sourceAddress")
        public var sourceAddress: Amazon.`Selling Partner`.FulfillmentInbound.AddressInput
        public var name: String?

        public init(
            destinationMarketplaces: [String],
            items: [Amazon.`Selling Partner`.FulfillmentInbound.ItemInput],
            sourceAddress: Amazon.`Selling Partner`.FulfillmentInbound.AddressInput,
            name: String? = nil
        ) {
            self.destinationMarketplaces = destinationMarketplaces
            self.items = items
            self.sourceAddress = sourceAddress
            self.name = name
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetPackingInformation: Hashable, Sendable, JSON.Coded {
        @Named("packageGroupings")
        public var packageGroupings: [Amazon.`Selling Partner`.FulfillmentInbound.PackageGroupingInput]

        public init(packageGroupings: [Amazon.`Selling Partner`.FulfillmentInbound.PackageGroupingInput]) {
            self.packageGroupings = packageGroupings
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply {
    public struct SetPackingInformationHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "ACTIVE"
        case voided = "VOIDED"
        case shipped = "SHIPPED"
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lastUpdatedTime = "LAST_UPDATED_TIME"
        case creationTime = "CREATION_TIME"
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.ListHeaders {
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

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.CreateHeaders {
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

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.GetHeaders {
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

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.SetPackingInformationHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.SetPackingInformationHeaders {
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
