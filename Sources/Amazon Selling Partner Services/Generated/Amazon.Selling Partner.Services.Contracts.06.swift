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

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AppointmentSlots: AppointmentSlots.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceJobId: String,
                _ query: AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Services.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Reply.ListHeaders, Amazon.`Selling Partner`.Services.GetAppointmentSlotsResponse>
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots: HTTP.Interface {}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "service/v1/serviceJobs"
        \.serviceJobId
        "appointmentSlots"
        HTTP.Query.form(AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Services.GetAppointmentSlotsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Services.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Services.GetAppointmentSlotsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Services.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots {
    public enum Request {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>
        @Named("startTime")
        public var startTime: String?
        @Named("endTime")
        public var endTime: String?

        public init(marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>, startTime: String? = nil, endTime: String? = nil) {
            self.marketplaceIds = marketplaceIds
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots {
    public enum Reply {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Reply.ListHeaders {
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
