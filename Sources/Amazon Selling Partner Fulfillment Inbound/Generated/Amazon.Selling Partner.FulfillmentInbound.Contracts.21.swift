public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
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

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrackingDetails: TrackingDetails.Interface, Sendable {
        public protocol Interface {
            func update(
                inboundPlanId: String,
                shipmentId: String,
                _ request: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Request.Update
            ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Reply.UpdateHeaders,
                    Amazon.`Selling Partner`.FulfillmentInbound.UpdateShipmentTrackingDetailsResponse
                >
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "inbound/fba/2024-03-20/inboundPlans"
        \.inboundPlanId
        "shipments"
        \.shipmentId
        "trackingDetails"
        HTTP.Body.json(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInbound.UpdateShipmentTrackingDetailsResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInbound.UpdateShipmentTrackingDetailsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("trackingDetails")
        public var trackingDetails: Amazon.`Selling Partner`.FulfillmentInbound.TrackingDetailsInput

        public init(trackingDetails: Amazon.`Selling Partner`.FulfillmentInbound.TrackingDetailsInput) {
            self.trackingDetails = trackingDetails
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Reply.UpdateHeaders {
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
