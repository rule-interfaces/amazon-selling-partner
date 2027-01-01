public import Amazon_Selling_Partner_Services_Types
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

extension AmazonSellingPartnerServicesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceJobs: ServiceJobs.Interface, Sendable {
        public protocol Interface {
            var cancellations: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Cancellations { get }
            var completions: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Completions { get }
            var appointments: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments { get }
            var appointmentSlots: AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots { get }
            func get(
                serviceJobId: String
            ) async throws(Amazon.`Selling Partner`.Services.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.GetHeaders, Amazon.`Selling Partner`.Services.GetServiceJobByServiceJobIdResponse>
            func list(
                _ query: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Services.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.ListHeaders, Amazon.`Selling Partner`.Services.GetServiceJobsResponse>
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs: HTTP.Interface {}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "service/v1/serviceJobs"
        \.serviceJobId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Services.GetServiceJobByServiceJobIdResponse.Codec>
            >,
            Amazon.`Selling Partner`.Services.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Services.GetServiceJobByServiceJobIdResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Services.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "service/v1/serviceJobs"
        HTTP.Query.form(
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.self
        ).minimum(
            1,
            "serviceOrderIds"
        ) { $0.serviceOrderIds?.elements.count }.minimum(
            1,
            "productOrderIds"
        ) { $0.productOrderIds?.elements.count }.minimum(1, "trackingIds") { $0.trackingIds?.elements.count }.minimum(1, "asins") { $0.asins?.elements.count }.minimum(
            1,
            "requiredSkills"
        ) { $0.requiredSkills?.elements.count }.minimum(1, "storeIds") { $0.storeIds?.elements.count }.minimum(
            1,
            "providerServiceJobReferenceIds"
        ) {
            $0.providerServiceJobReferenceIds?.elements.count
        }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Services.GetServiceJobsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Services.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Services.GetServiceJobsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Services.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs {
    public enum Request {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>
        @Named("serviceOrderIds")
        public var serviceOrderIds: Amazon.`Selling Partner`.Services.Joined<String>?
        @Named("productOrderIds")
        public var productOrderIds: Amazon.`Selling Partner`.Services.Joined<String>?
        @Named("trackingIds")
        public var trackingIds: Amazon.`Selling Partner`.Services.Joined<String>?
        @Named("serviceJobStatus")
        public var serviceJobStatus: Amazon.`Selling Partner`.Services.Joined<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.ServiceJobStatus>?
        @Named("pageToken")
        public var pageToken: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("sortField")
        public var sortField: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.SortField?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.SortOrder?
        @Named("createdAfter")
        public var createdAfter: String?
        @Named("createdBefore")
        public var createdBefore: String?
        @Named("lastUpdatedAfter")
        public var lastUpdatedAfter: String?
        @Named("lastUpdatedBefore")
        public var lastUpdatedBefore: String?
        @Named("scheduleStartDate")
        public var scheduleStartDate: String?
        @Named("scheduleEndDate")
        public var scheduleEndDate: String?
        public var asins: Amazon.`Selling Partner`.Services.Joined<String>?
        @Named("requiredSkills")
        public var requiredSkills: Amazon.`Selling Partner`.Services.Joined<String>?
        @Named("storeIds")
        public var storeIds: Amazon.`Selling Partner`.Services.Joined<String>?
        @Named("providerServiceJobReferenceIds")
        public var providerServiceJobReferenceIds: Amazon.`Selling Partner`.Services.Joined<String>?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
            serviceOrderIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
            productOrderIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
            trackingIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
            serviceJobStatus: Amazon.`Selling Partner`.Services.Joined<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.ServiceJobStatus>? = nil,
            pageToken: String? = nil,
            pageSize: Int64? = nil,
            sortField: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.SortField? = nil,
            sortOrder: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.SortOrder? = nil,
            createdAfter: String? = nil,
            createdBefore: String? = nil,
            lastUpdatedAfter: String? = nil,
            lastUpdatedBefore: String? = nil,
            scheduleStartDate: String? = nil,
            scheduleEndDate: String? = nil,
            asins: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
            requiredSkills: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
            storeIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
            providerServiceJobReferenceIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.serviceOrderIds = serviceOrderIds
            self.productOrderIds = productOrderIds
            self.trackingIds = trackingIds
            self.serviceJobStatus = serviceJobStatus
            self.pageToken = pageToken
            self.pageSize = pageSize
            self.sortField = sortField
            self.sortOrder = sortOrder
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.lastUpdatedAfter = lastUpdatedAfter
            self.lastUpdatedBefore = lastUpdatedBefore
            self.scheduleStartDate = scheduleStartDate
            self.scheduleEndDate = scheduleEndDate
            self.asins = asins
            self.requiredSkills = requiredSkills
            self.storeIds = storeIds
            self.providerServiceJobReferenceIds = providerServiceJobReferenceIds
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs {
    public enum Reply {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.GetHeaders {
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

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.ServiceJobStatus {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery {
    public enum ServiceJobStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notServiced = "NOT_SERVICED"
        case cancelled = "CANCELLED"
        case completed = "COMPLETED"
        case pendingSchedule = "PENDING_SCHEDULE"
        case notFulfillable = "NOT_FULFILLABLE"
        case hold = "HOLD"
        case paymentDeclined = "PAYMENT_DECLINED"
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case jobDate = "JOB_DATE"
        case jobStatus = "JOB_STATUS"
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.ListHeaders {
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
