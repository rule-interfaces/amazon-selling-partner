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

extension AmazonSellingPartnerServicesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reservation: Reservation.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: AmazonSellingPartnerServicesContracts.API.Reservation.Request.CreateQuery,
                _ request: AmazonSellingPartnerServicesContracts.API.Reservation.Request.Create
            ) async throws(Amazon.`Selling Partner`.Services.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CreateHeaders, Amazon.`Selling Partner`.Services.CreateReservationResponse>
            func update(
                reservationId: String,
                _ query: AmazonSellingPartnerServicesContracts.API.Reservation.Request.UpdateQuery,
                _ request: AmazonSellingPartnerServicesContracts.API.Reservation.Request.Update
            ) async throws(Amazon.`Selling Partner`.Services.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.Reservation.Reply.UpdateHeaders, Amazon.`Selling Partner`.Services.UpdateReservationResponse>
            func cancel(
                reservationId: String,
                _ query: AmazonSellingPartnerServicesContracts.API.Reservation.Request.CancelQuery
            ) async throws(Amazon.`Selling Partner`.Services.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CancelHeaders, Amazon.`Selling Partner`.Services.CancelReservationResponse>
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation: HTTP.Interface {}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "service/v1/reservation"
        HTTP.Query.form(AmazonSellingPartnerServicesContracts.API.Reservation.Request.CreateQuery.self)
        HTTP.Body.json(AmazonSellingPartnerServicesContracts.API.Reservation.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Services.CreateReservationResponse.Codec>
            >,
            Amazon.`Selling Partner`.Services.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Services.CreateReservationResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Services.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "service/v1/reservation"
        \.reservationId
        HTTP.Query.form(AmazonSellingPartnerServicesContracts.API.Reservation.Request.UpdateQuery.self)
        HTTP.Body.json(AmazonSellingPartnerServicesContracts.API.Reservation.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerServicesContracts.API.Reservation.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Services.UpdateReservationResponse.Codec>
            >,
            Amazon.`Selling Partner`.Services.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerServicesContracts.API.Reservation.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Services.UpdateReservationResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Services.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "service/v1/reservation"
        \.reservationId
        HTTP.Query.form(AmazonSellingPartnerServicesContracts.API.Reservation.Request.CancelQuery.self).minimum(1, "marketplaceIds") { $0.marketplaceIds.elements.count }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CancelHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Services.CancelReservationResponse.Codec>
            >,
            Amazon.`Selling Partner`.Services.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CancelHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Services.CancelReservationResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Services.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation {
    public enum Request {}
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>

        public init(marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>) {
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: String
        public var reservation: Amazon.`Selling Partner`.Services.Reservation

        public init(resourceId: String, reservation: Amazon.`Selling Partner`.Services.Reservation) {
            self.resourceId = resourceId
            self.reservation = reservation
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>

        public init(marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>) {
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: String
        public var reservation: Amazon.`Selling Partner`.Services.Reservation

        public init(resourceId: String, reservation: Amazon.`Selling Partner`.Services.Reservation) {
            self.resourceId = resourceId
            self.reservation = reservation
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>

        public init(marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>) {
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation {
    public enum Reply {}
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Reply {
    public struct CancelHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CreateHeaders {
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

extension AmazonSellingPartnerServicesContracts.API.Reservation.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Reply.UpdateHeaders {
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

extension AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CancelHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CancelHeaders {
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
