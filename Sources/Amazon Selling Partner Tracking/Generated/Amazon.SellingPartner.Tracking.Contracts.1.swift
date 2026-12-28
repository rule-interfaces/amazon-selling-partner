public import Amazon_Selling_Partner_Tracking_Types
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

extension AmazonSellingPartnerTrackingContracts.API.Shipments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Track: Track.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetQuery,
                _ headers: AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetHeaders
            ) async throws(Amazon.SellingPartner.Tracking.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Reply.GetHeaders, Amazon.SellingPartner.Tracking.GetShipmentTrackingResponse>
        }
    }
}

extension AmazonSellingPartnerTrackingContracts.API.Shipments.Track: HTTP.Interface {}

extension AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tracking/2026-01-30/shipments/track"
        HTTP.Query.form(AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetQuery.self)
        HTTP.Header.record(AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.SellingPartner.Tracking.GetShipmentTrackingResponse.Codec>
            >,
            Amazon.SellingPartner.Tracking.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.SellingPartner.Tracking.GetShipmentTrackingResponse.coder)
            ),
            or: Amazon.SellingPartner.Tracking.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerTrackingContracts.API.Shipments.Track {
    public enum Request {}
}

extension AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var acsin: String?
        public var aftn: String?
        @Named("containerNumber")
        public var containerNumber: String?
        @Named("houseBillOfLadingNumber")
        public var houseBillOfLadingNumber: String?
        @Named("proNumber")
        public var proNumber: String?
        @Named("carrierTracking.trackingNumber")
        public var carrierTrackingTrackingNumber: String?
        @Named("carrierTracking.carrierCode")
        public var carrierTrackingCarrierCode: String?

        public init(
            id: String? = nil,
            acsin: String? = nil,
            aftn: String? = nil,
            containerNumber: String? = nil,
            houseBillOfLadingNumber: String? = nil,
            proNumber: String? = nil,
            carrierTrackingTrackingNumber: String? = nil,
            carrierTrackingCarrierCode: String? = nil
        ) {
            self.id = id
            self.acsin = acsin
            self.aftn = aftn
            self.containerNumber = containerNumber
            self.houseBillOfLadingNumber = houseBillOfLadingNumber
            self.proNumber = proNumber
            self.carrierTrackingTrackingNumber = carrierTrackingTrackingNumber
            self.carrierTrackingCarrierCode = carrierTrackingCarrierCode
        }
    }
}

extension AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptLanguage: String?

        public init(acceptLanguage: String? = nil) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension AmazonSellingPartnerTrackingContracts.API.Shipments.Track {
    public enum Reply {}
}

extension AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetHeaders {
    public static var names: [String] { ["Accept-Language"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptLanguage: values.acceptLanguage)
    }

    public var values: Values { .init(acceptLanguage: acceptLanguage) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Language")
        public var acceptLanguage: String?

        public init(acceptLanguage: String? = nil) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Reply.GetHeaders {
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
