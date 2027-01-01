public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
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
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
public import JSON_Macros

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transport: Transport.Interface, Sendable {
        public protocol Interface {
            func update(
                shipmentId: String,
                _ request: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Request.Update
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Reply.UpdateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport: HTTP.Interface {}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "awd/2024-05-09/inboundShipments"
        \.shipmentId
        "transport"
        HTTP.Body.json(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Reply.UpdateHeaders>, HTTP.Reply.Nothing>,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Reply.UpdateHeaders.self), HTTP.Reply.Nothing()),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport {
    public enum Request {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("trackingDetails")
        public var trackingDetails: [Amazon.`Selling Partner`.WarehousingAndDistribution.TrackingDetails]

        public init(trackingDetails: [Amazon.`Selling Partner`.WarehousingAndDistribution.TrackingDetails]) {
            self.trackingDetails = trackingDetails
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport {
    public enum Reply {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Reply.UpdateHeaders {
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
