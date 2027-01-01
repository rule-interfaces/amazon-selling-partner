public import Amazon_Selling_Partner_Application_Integrations_Types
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

extension AmazonSellingPartnerApplicationIntegrationsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notifications: Notifications.Interface, Sendable {
        public protocol Interface {
            var deletion: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion { get }
            func create(
                _ request: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.Create
            ) async throws(Amazon.`Selling Partner`.ApplicationIntegrations.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply.CreateHeaders,
                    Amazon.`Selling Partner`.ApplicationIntegrations.CreateNotificationResponse
                >
            func recordFeedback(
                notificationId: String,
                _ request: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.RecordFeedback
            ) async throws(Amazon.`Selling Partner`.ApplicationIntegrations.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply.RecordFeedbackHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications: HTTP.Interface {}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "appIntegrations/2024-04-01/notifications"
        HTTP.Body.json(AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ApplicationIntegrations.CreateNotificationResponse.Codec>
            >,
            Amazon.`Selling Partner`.ApplicationIntegrations.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ApplicationIntegrations.CreateNotificationResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ApplicationIntegrations.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.RecordFeedback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "appIntegrations/2024-04-01/notifications"
        \.notificationId
        "feedback"
        HTTP.Body.json(AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.RecordFeedback.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply.RecordFeedbackHeaders>, HTTP.Reply.Nothing>,
            Amazon.`Selling Partner`.ApplicationIntegrations.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply.RecordFeedbackHeaders.self), HTTP.Reply.Nothing()),
            or: Amazon.`Selling Partner`.ApplicationIntegrations.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications {
    public enum Request {}
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("templateId")
        public var templateId: String
        @Named("notificationParameters")
        public var notificationParameters: JSON
        @Named("marketplaceId")
        public var marketplaceId: String?

        public init(templateId: String, notificationParameters: JSON, marketplaceId: String? = nil) {
            self.templateId = templateId
            self.notificationParameters = notificationParameters
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordFeedback: Hashable, Sendable, JSON.Coded {
        @Named("feedbackActionCode")
        public let feedbackActionCode: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.RecordFeedback.FeedbackActionCode

        public init() {
            self.feedbackActionCode = .sellerActionCompleted
        }

        private init(feedbackActionCode: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.RecordFeedback.FeedbackActionCode) {
            self.feedbackActionCode = feedbackActionCode
        }
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications {
    public enum Reply {}
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply {
    public struct RecordFeedbackHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply.CreateHeaders {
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

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.RecordFeedback.FeedbackActionCode {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.RecordFeedback {
    public enum FeedbackActionCode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sellerActionCompleted = "SELLER_ACTION_COMPLETED"
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply.RecordFeedbackHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply.RecordFeedbackHeaders {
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
