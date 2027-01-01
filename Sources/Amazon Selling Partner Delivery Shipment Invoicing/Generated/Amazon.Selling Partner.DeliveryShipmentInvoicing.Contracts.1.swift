public import Amazon_Selling_Partner_Delivery_Shipment_Invoicing_Types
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

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.DeliveryShipmentInvoicing.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Reply.GetHeaders,
                    Amazon.`Selling Partner`.DeliveryShipmentInvoicing.GetInvoiceStatusResponse
                >
        }
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status: HTTP.Interface {}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "delivery/2022-07-01/invoice/status"
        HTTP.Query.form(AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.DeliveryShipmentInvoicing.GetInvoiceStatusResponse.Codec>
            >,
            Amazon.`Selling Partner`.DeliveryShipmentInvoicing.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.DeliveryShipmentInvoicing.GetInvoiceStatusResponse.coder)
            ),
            or: Amazon.`Selling Partner`.DeliveryShipmentInvoicing.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status {
    public enum Request {}
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("invoiceType")
        public let invoiceType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery.InvoiceType
        @Named("programType")
        public var programType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery.ProgramType
        @Named("orderId")
        public var orderId: String?
        @Named("shipmentId")
        public var shipmentId: String?
        @Named("invoiceId")
        public var invoiceId: String?

        public init(
            marketplaceId: String,
            programType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery.ProgramType,
            orderId: String? = nil,
            shipmentId: String? = nil,
            invoiceId: String? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.programType = programType
            self.orderId = orderId
            self.shipmentId = shipmentId
            self.invoiceId = invoiceId
            self.invoiceType = .outbound
        }

        private init(
            marketplaceId: String,
            invoiceType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery.InvoiceType,
            programType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery.ProgramType,
            orderId: String?,
            shipmentId: String?,
            invoiceId: String?
        ) {
            self.marketplaceId = marketplaceId
            self.invoiceType = invoiceType
            self.programType = programType
            self.orderId = orderId
            self.shipmentId = shipmentId
            self.invoiceId = invoiceId
        }
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status {
    public enum Reply {}
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery.InvoiceType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery.ProgramType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery {
    public enum InvoiceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case outbound = "Outbound"
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery {
    public enum ProgramType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case easyShip = "EasyShip"
        case fbaOnSite = "FbaOnSite"
        case selfShip = "SelfShip"
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Reply.GetHeaders {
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
