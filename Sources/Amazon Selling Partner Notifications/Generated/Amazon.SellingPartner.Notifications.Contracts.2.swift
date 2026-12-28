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
    public struct Destinations: Destinations.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Amazon.SellingPartner.Notifications.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.ListHeaders, Amazon.SellingPartner.Notifications.GetDestinationsResponse>
            func create(
                _ request: AmazonSellingPartnerNotificationsContracts.API.Destinations.Request.Create
            ) async throws(Amazon.SellingPartner.Notifications.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.CreateHeaders, Amazon.SellingPartner.Notifications.CreateDestinationResponse>
            func get(
                destinationId: String
            ) async throws(Amazon.SellingPartner.Notifications.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.GetHeaders, Amazon.SellingPartner.Notifications.GetDestinationResponse>
            func delete(
                destinationId: String
            ) async throws(Amazon.SellingPartner.Notifications.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.DeleteHeaders, Amazon.SellingPartner.Notifications.DeleteDestinationResponse>
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations: HTTP.Interface {}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "notifications/v1/destinations"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.SellingPartner.Notifications.GetDestinationsResponse.Codec>
            >,
            Amazon.SellingPartner.Notifications.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.SellingPartner.Notifications.GetDestinationsResponse.coder)
            ),
            or: Amazon.SellingPartner.Notifications.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "notifications/v1/destinations"
        HTTP.Body.json(AmazonSellingPartnerNotificationsContracts.API.Destinations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.SellingPartner.Notifications.CreateDestinationResponse.Codec>
            >,
            Amazon.SellingPartner.Notifications.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.SellingPartner.Notifications.CreateDestinationResponse.coder)
            ),
            or: Amazon.SellingPartner.Notifications.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "notifications/v1/destinations"
        \.destinationId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.SellingPartner.Notifications.GetDestinationResponse.Codec>
            >,
            Amazon.SellingPartner.Notifications.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.SellingPartner.Notifications.GetDestinationResponse.coder)
            ),
            or: Amazon.SellingPartner.Notifications.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "notifications/v1/destinations"
        \.destinationId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Amazon.SellingPartner.Notifications.DeleteDestinationResponse.Codec>
            >,
            Amazon.SellingPartner.Notifications.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(Amazon.SellingPartner.Notifications.DeleteDestinationResponse.coder)
            ),
            or: Amazon.SellingPartner.Notifications.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations {
    public enum Request {}
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("resourceSpecification")
        public var resourceSpecification: Amazon.SellingPartner.Notifications.DestinationResourceSpecification
        public var name: String

        public init(resourceSpecification: Amazon.SellingPartner.Notifications.DestinationResourceSpecification, name: String) {
            self.resourceSpecification = resourceSpecification
            self.name = name
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations {
    public enum Reply {}
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.ListHeaders {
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

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.CreateHeaders {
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

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.GetHeaders {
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

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.DeleteHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.DeleteHeaders {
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
