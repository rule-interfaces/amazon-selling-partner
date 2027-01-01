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
    public struct SelfShipAppointmentCancellation: SelfShipAppointmentCancellation.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                inboundPlanId: String,
                shipmentId: String,
                _ request: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction
            ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.Reply.CallAsFunctionHeaders,
                    Amazon.`Selling Partner`.FulfillmentInbound.CancelSelfShipAppointmentResponse
                >
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "inbound/fba/2024-03-20/inboundPlans"
        \.inboundPlanId
        "shipments"
        \.shipmentId
        "selfShipAppointmentCancellation"
        HTTP.Body.json(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.Reply.CallAsFunctionHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInbound.CancelSelfShipAppointmentResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.Reply.CallAsFunctionHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInbound.CancelSelfShipAppointmentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation {
    public enum RequestValues {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("reasonComment")
        public var reasonComment: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction.ReasonComment?

        public init(reasonComment: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction.ReasonComment? = nil) {
            self.reasonComment = reasonComment
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.Reply {
    public struct CallAsFunctionHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction.ReasonComment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPOINTMENT_REQUESTED_BY_MISTAKE": .appointmentRequestedByMistake
            case "VEHICLE_DELAY": .vehicleDelay
            case "SLOT_NOT_SUITABLE": .slotNotSuitable
            case "OUTSIDE_CARRIER_BUSINESS_HOURS": .outsideCarrierBusinessHours
            case "UNFAVOURABLE_EXTERNAL_CONDITIONS": .unfavourableExternalConditions
            case "PROCUREMENT_DELAY": .procurementDelay
            case "SHIPPING_PLAN_CHANGED": .shippingPlanChanged
            case "INCREASED_QUANTITY": .increasedQuantity
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appointmentRequestedByMistake: "APPOINTMENT_REQUESTED_BY_MISTAKE"
        case .vehicleDelay: "VEHICLE_DELAY"
        case .slotNotSuitable: "SLOT_NOT_SUITABLE"
        case .outsideCarrierBusinessHours: "OUTSIDE_CARRIER_BUSINESS_HOURS"
        case .unfavourableExternalConditions: "UNFAVOURABLE_EXTERNAL_CONDITIONS"
        case .procurementDelay: "PROCUREMENT_DELAY"
        case .shippingPlanChanged: "SHIPPING_PLAN_CHANGED"
        case .increasedQuantity: "INCREASED_QUANTITY"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction {
    public enum ReasonComment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appointmentRequestedByMistake
        case vehicleDelay
        case slotNotSuitable
        case outsideCarrierBusinessHours
        case unfavourableExternalConditions
        case procurementDelay
        case shippingPlanChanged
        case increasedQuantity
        case other
        case otherValue(String)
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.Reply.CallAsFunctionHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.Reply.CallAsFunctionHeaders {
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
