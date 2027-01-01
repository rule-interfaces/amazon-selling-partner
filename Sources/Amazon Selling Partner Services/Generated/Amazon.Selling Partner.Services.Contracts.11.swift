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

extension AmazonSellingPartnerServicesContracts.API.ServiceResources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedules: Schedules.Interface, Sendable {
        public protocol Interface {
            func update(
                resourceId: String,
                _ query: AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request.UpdateQuery,
                _ request: AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request.Update
            ) async throws(Amazon.`Selling Partner`.Services.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Reply.UpdateHeaders, Amazon.`Selling Partner`.Services.UpdateScheduleResponse>
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules: HTTP.Interface {}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "service/v1/serviceResources"
        \.resourceId
        "schedules"
        HTTP.Query.form(AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request.UpdateQuery.self)
        HTTP.Body.json(AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Services.UpdateScheduleResponse.Codec>
            >,
            Amazon.`Selling Partner`.Services.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Services.UpdateScheduleResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Services.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules {
    public enum Request {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>

        public init(marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>) {
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var schedules: [Amazon.`Selling Partner`.Services.AvailabilityRecord]

        public init(schedules: [Amazon.`Selling Partner`.Services.AvailabilityRecord]) {
            self.schedules = schedules
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules {
    public enum Reply {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Reply.UpdateHeaders {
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
