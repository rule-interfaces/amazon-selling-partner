public import Amazon_Selling_Partner_Shipment_Invoicing_Types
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

extension AmazonSellingPartnerShipmentInvoicingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shipments: Shipments.Interface, Sendable {
        public protocol Interface {
            var invoice: AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice { get }
            func get(
                shipmentId: String
            ) async throws(Amazon.`Selling Partner`.ShipmentInvoicing.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Reply.GetHeaders, Amazon.`Selling Partner`.ShipmentInvoicing.GetShipmentDetailsResponse>
        }
    }
}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments: HTTP.Interface {}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fba/outbound/brazil/v0/shipments"
        \.shipmentId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ShipmentInvoicing.GetShipmentDetailsResponse.Codec>
            >,
            Amazon.`Selling Partner`.ShipmentInvoicing.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ShipmentInvoicing.GetShipmentDetailsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ShipmentInvoicing.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments {
    public enum Reply {}
}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Reply.GetHeaders {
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
