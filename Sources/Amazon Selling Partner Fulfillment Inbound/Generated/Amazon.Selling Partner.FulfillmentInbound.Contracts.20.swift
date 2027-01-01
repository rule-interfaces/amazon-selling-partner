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
    public struct SourceAddress: SourceAddress.Interface, Sendable {
        public protocol Interface {
            func update(
                inboundPlanId: String,
                shipmentId: String,
                _ request: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Request.Update
            ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Reply.UpdateHeaders,
                    Amazon.`Selling Partner`.FulfillmentInbound.UpdateShipmentSourceAddressResponse
                >
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "inbound/fba/2024-03-20/inboundPlans"
        \.inboundPlanId
        "shipments"
        \.shipmentId
        "sourceAddress"
        HTTP.Body.json(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInbound.UpdateShipmentSourceAddressResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInbound.UpdateShipmentSourceAddressResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var address: Amazon.`Selling Partner`.FulfillmentInbound.AddressInput

        public init(address: Amazon.`Selling Partner`.FulfillmentInbound.AddressInput) {
            self.address = address
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Reply.UpdateHeaders {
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
