public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
import Coder_Macros
public import Form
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
public import JSON_Macros

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func submit(
                sellerFulfillmentOrderId: String,
                _ request: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Request.Submit
            ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Reply.SubmitHeaders,
                    Amazon.`Selling Partner`.FulfillmentOutboundV2020.SubmitFulfillmentOrderStatusUpdateResponse
                >
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "fba/outbound/2020-07-01/fulfillmentOrders"
        \.sellerFulfillmentOrderId
        "status"
        HTTP.Body.json(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Request.Submit.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Reply.SubmitHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentOutboundV2020.SubmitFulfillmentOrderStatusUpdateResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Reply.SubmitHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentOutboundV2020.SubmitFulfillmentOrderStatusUpdateResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        @Named("fulfillmentOrderStatus")
        public var fulfillmentOrderStatus: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Request.Submit.FulfillmentOrderStatus?

        public init(fulfillmentOrderStatus: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Request.Submit.FulfillmentOrderStatus? = nil) {
            self.fulfillmentOrderStatus = fulfillmentOrderStatus
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Reply {
    public struct SubmitHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Request.Submit.FulfillmentOrderStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "New": .new
            case "Received": .received
            case "Planning": .planning
            case "Processing": .processing
            case "Cancelled": .cancelled
            case "Complete": .complete
            case "CompletePartialled": .completePartialled
            case "Unfulfillable": .unfulfillable
            case "Invalid": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "New"
        case .received: "Received"
        case .planning: "Planning"
        case .processing: "Processing"
        case .cancelled: "Cancelled"
        case .complete: "Complete"
        case .completePartialled: "CompletePartialled"
        case .unfulfillable: "Unfulfillable"
        case .invalid: "Invalid"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Request.Submit {
    public enum FulfillmentOrderStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case received
        case planning
        case processing
        case cancelled
        case complete
        case completePartialled
        case unfulfillable
        case invalid
        case other(String)
    }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Reply.SubmitHeaders {
    public static var names: [String] { ["x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Reply.SubmitHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}
