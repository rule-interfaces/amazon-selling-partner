public import Amazon_Selling_Partner_Notifications_Types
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

extension AmazonSellingPartnerNotificationsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Notifications.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.ListHeaders, Amazon.`Selling Partner`.Notifications.GetSubscriptionsResponse>
            func get(
                notificationType: String,
                _ query: AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.GetNotificationTypeQuery
            ) async throws(Amazon.`Selling Partner`.Notifications.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.GetNotificationTypeQueryHeaders,
                    Amazon.`Selling Partner`.Notifications.GetSubscriptionResponse
                >
            func create(
                notificationType: String,
                _ request: AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.Create
            ) async throws(Amazon.`Selling Partner`.Notifications.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.CreateHeaders, Amazon.`Selling Partner`.Notifications.CreateSubscriptionResponse>
            func get(
                notificationType: String,
                subscriptionId: String
            ) async throws(Amazon.`Selling Partner`.Notifications.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.GetNotificationTypeSubscriptionIdHeaders,
                    Amazon.`Selling Partner`.Notifications.GetSubscriptionByIdResponse
                >
            func delete(
                notificationType: String,
                subscriptionId: String
            ) async throws(Amazon.`Selling Partner`.Notifications.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.DeleteHeaders, Amazon.`Selling Partner`.Notifications.DeleteSubscriptionByIdResponse>
            func sendTestNotification(
                notificationType: String,
                _ request: AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.SendTestNotification
            ) async throws(Amazon.`Selling Partner`.Notifications.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.SendTestNotificationHeaders,
                    Amazon.`Selling Partner`.Notifications.SendTestNotificationResponse
                >
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions: HTTP.Interface {}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "notifications/v1/subscriptions"
        HTTP.Query.form(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.ListQuery.self).minimum(1, "notificationTypes") { $0.notificationTypes.elements.count }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Notifications.GetSubscriptionsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Notifications.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Notifications.GetSubscriptionsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Notifications.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.GetNotificationTypeQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "notifications/v1/subscriptions"
        \.notificationType
        HTTP.Query.form(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.GetNotificationTypeQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.GetNotificationTypeQueryHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Notifications.GetSubscriptionResponse.Codec>
            >,
            Amazon.`Selling Partner`.Notifications.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.GetNotificationTypeQueryHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Notifications.GetSubscriptionResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Notifications.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "notifications/v1/subscriptions"
        \.notificationType
        HTTP.Body.json(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Notifications.CreateSubscriptionResponse.Codec>
            >,
            Amazon.`Selling Partner`.Notifications.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Notifications.CreateSubscriptionResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Notifications.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.GetNotificationTypeSubscriptionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "notifications/v1/subscriptions"
        \.notificationType
        \.subscriptionId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.GetNotificationTypeSubscriptionIdHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Notifications.GetSubscriptionByIdResponse.Codec>
            >,
            Amazon.`Selling Partner`.Notifications.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.GetNotificationTypeSubscriptionIdHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Notifications.GetSubscriptionByIdResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Notifications.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "notifications/v1/subscriptions"
        \.notificationType
        \.subscriptionId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Notifications.DeleteSubscriptionByIdResponse.Codec>
            >,
            Amazon.`Selling Partner`.Notifications.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Notifications.DeleteSubscriptionByIdResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Notifications.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.SendTestNotification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "notifications/v1/subscriptions"
        \.notificationType
        "testNotification"
        HTTP.Body.json(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.SendTestNotification.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.SendTestNotificationHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Notifications.SendTestNotificationResponse.Codec>
            >,
            Amazon.`Selling Partner`.Notifications.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.SendTestNotificationHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Notifications.SendTestNotificationResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Notifications.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions {
    public enum Request {}
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("notificationTypes")
        public var notificationTypes: Amazon.`Selling Partner`.Notifications.Joined<String>
        @Named("payloadVersion")
        public var payloadVersion: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("nextToken")
        public var nextToken: String?

        public init(notificationTypes: Amazon.`Selling Partner`.Notifications.Joined<String>, payloadVersion: String? = nil, pageSize: Int64? = nil, nextToken: String? = nil) {
            self.notificationTypes = notificationTypes
            self.payloadVersion = payloadVersion
            self.pageSize = pageSize
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNotificationTypeQuery: Hashable, Sendable, Form.Coded {
        @Named("payloadVersion")
        public var payloadVersion: String?

        public init(payloadVersion: String? = nil) {
            self.payloadVersion = payloadVersion
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("payloadVersion")
        public var payloadVersion: String
        @Named("destinationId")
        public var destinationId: String
        @Named("processingDirective")
        public var processingDirective: Amazon.`Selling Partner`.Notifications.ProcessingDirective?

        public init(payloadVersion: String, destinationId: String, processingDirective: Amazon.`Selling Partner`.Notifications.ProcessingDirective? = nil) {
            self.payloadVersion = payloadVersion
            self.destinationId = destinationId
            self.processingDirective = processingDirective
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendTestNotification: Hashable, Sendable, JSON.Coded {
        @Named("destinationId")
        public var destinationId: String?
        @Named("testNotification")
        public var testNotification: Amazon.`Selling Partner`.Notifications.TestNotification?

        public init(destinationId: String? = nil, testNotification: Amazon.`Selling Partner`.Notifications.TestNotification? = nil) {
            self.destinationId = destinationId
            self.testNotification = testNotification
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions {
    public enum Reply {}
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply {
    public struct GetNotificationTypeQueryHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply {
    public struct GetNotificationTypeSubscriptionIdHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply {
    public struct SendTestNotificationHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.ListHeaders {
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

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.GetNotificationTypeQueryHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.GetNotificationTypeQueryHeaders {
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

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.CreateHeaders {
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

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.GetNotificationTypeSubscriptionIdHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.GetNotificationTypeSubscriptionIdHeaders {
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

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.DeleteHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.DeleteHeaders {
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

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.SendTestNotificationHeaders {
    public static var names: [String] { ["x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.SendTestNotificationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}
