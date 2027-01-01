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
    public struct Fulfillment: Fulfillment.Interface, Sendable {
        public protocol Interface {
            func set(
                serviceJobId: String,
                appointmentId: String,
                _ request: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Request.Set
            ) async throws(Amazon.`Selling Partner`.Services.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Reply.SetHeaders, String>
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment: HTTP.Interface {}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "service/v1/serviceJobs"
        \.serviceJobId
        "appointments"
        \.appointmentId
        "fulfillment"
        HTTP.Body.json(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Request.Set.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Reply.SetHeaders>, HTTP.Reply.JSON<String.Codec>>,
            Amazon.`Selling Partner`.Services.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Reply.SetHeaders.self), HTTP.Reply.JSON(String.coder)),
            or: Amazon.`Selling Partner`.Services.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment {
    public enum Request {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("estimatedArrivalTime")
        public var estimatedArrivalTime: Amazon.`Selling Partner`.Services.DateTimeRange?
        @Named("fulfillmentTime")
        public var fulfillmentTime: Amazon.`Selling Partner`.Services.FulfillmentTime?
        @Named("appointmentResources")
        public var appointmentResources: [Amazon.`Selling Partner`.Services.AppointmentResource]?
        @Named("fulfillmentDocuments")
        public var fulfillmentDocuments: [Amazon.`Selling Partner`.Services.FulfillmentDocument]?

        public init(
            estimatedArrivalTime: Amazon.`Selling Partner`.Services.DateTimeRange? = nil,
            fulfillmentTime: Amazon.`Selling Partner`.Services.FulfillmentTime? = nil,
            appointmentResources: [Amazon.`Selling Partner`.Services.AppointmentResource]? = nil,
            fulfillmentDocuments: [Amazon.`Selling Partner`.Services.FulfillmentDocument]? = nil
        ) {
            self.estimatedArrivalTime = estimatedArrivalTime
            self.fulfillmentTime = fulfillmentTime
            self.appointmentResources = appointmentResources
            self.fulfillmentDocuments = fulfillmentDocuments
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment {
    public enum Reply {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Reply {
    public struct SetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Reply.SetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Reply.SetHeaders {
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
