public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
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

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tracking: Tracking.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Reply.GetHeaders,
                    Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetPackageTrackingDetailsResponse
                >
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fba/outbound/2020-07-01/tracking"
        HTTP.Query.form(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetPackageTrackingDetailsResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetPackageTrackingDetailsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("packageNumber")
        public var packageNumber: Int32

        public init(packageNumber: Int32) {
            self.packageNumber = packageNumber
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Reply.GetHeaders {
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
