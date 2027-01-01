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

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Appointments: Appointments.Interface, Sendable {
        public protocol Interface {
            var resources: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources { get }
            var fulfillment: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment { get }
            func add(
                serviceJobId: String,
                _ request: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Add
            ) async throws(Amazon.`Selling Partner`.Services.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.AddHeaders, Amazon.`Selling Partner`.Services.SetAppointmentResponse>
            func reschedule(
                serviceJobId: String,
                appointmentId: String,
                _ request: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Reschedule
            ) async throws(Amazon.`Selling Partner`.Services.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.RescheduleHeaders, Amazon.`Selling Partner`.Services.SetAppointmentResponse>
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments: HTTP.Interface {}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "service/v1/serviceJobs"
        \.serviceJobId
        "appointments"
        HTTP.Body.json(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Add.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.AddHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Services.SetAppointmentResponse.Codec>
            >,
            Amazon.`Selling Partner`.Services.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.AddHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Services.SetAppointmentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Services.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reschedule: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "service/v1/serviceJobs"
        \.serviceJobId
        "appointments"
        \.appointmentId
        HTTP.Body.json(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Reschedule.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.RescheduleHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Services.SetAppointmentResponse.Codec>
            >,
            Amazon.`Selling Partner`.Services.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.RescheduleHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Services.SetAppointmentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Services.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments {
    public enum Request {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        @Named("appointmentTime")
        public var appointmentTime: Amazon.`Selling Partner`.Services.AppointmentTimeInput

        public init(appointmentTime: Amazon.`Selling Partner`.Services.AppointmentTimeInput) {
            self.appointmentTime = appointmentTime
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reschedule: Hashable, Sendable, JSON.Coded {
        @Named("appointmentTime")
        public var appointmentTime: Amazon.`Selling Partner`.Services.AppointmentTimeInput
        @Named("rescheduleReasonCode")
        public var rescheduleReasonCode: String

        public init(appointmentTime: Amazon.`Selling Partner`.Services.AppointmentTimeInput, rescheduleReasonCode: String) {
            self.appointmentTime = appointmentTime
            self.rescheduleReasonCode = rescheduleReasonCode
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments {
    public enum Reply {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply {
    public struct AddHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply {
    public struct RescheduleHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.AddHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.AddHeaders {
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

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.RescheduleHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.RescheduleHeaders {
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
