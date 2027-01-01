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
public import JSON
import JSON_Decimal
public import JSON_Macros

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func assign(
                serviceJobId: String,
                appointmentId: String,
                _ request: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Request.Assign
            ) async throws(Amazon.`Selling Partner`.Services.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Reply.AssignHeaders,
                    Amazon.`Selling Partner`.Services.AssignAppointmentResourcesResponse
                >
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources: HTTP.Interface {}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Assign: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "service/v1/serviceJobs"
        \.serviceJobId
        "appointments"
        \.appointmentId
        "resources"
        HTTP.Body.json(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Request.Assign.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Reply.AssignHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Services.AssignAppointmentResourcesResponse.Codec>
            >,
            Amazon.`Selling Partner`.Services.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Reply.AssignHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Services.AssignAppointmentResourcesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Services.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources {
    public enum Request {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assign: Hashable, Sendable, JSON.Coded {
        public var resources: [Amazon.`Selling Partner`.Services.AppointmentResource]

        public init(resources: [Amazon.`Selling Partner`.Services.AppointmentResource]) {
            self.resources = resources
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources {
    public enum Reply {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Reply {
    public struct AssignHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Reply.AssignHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Reply.AssignHeaders {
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
