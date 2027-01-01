public import Amazon_Selling_Partner_Delivery_Shipment_Invoicing_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
import Form_IETF_RFC_4648
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_4648
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_4648
public import JSON_Macros

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoice: Invoice.Interface, Sendable {
        public protocol Interface {
            var status: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status { get }
            func submit(
                _ query: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.SubmitQuery,
                _ request: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit
            ) async throws(Amazon.`Selling Partner`.DeliveryShipmentInvoicing.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Reply.SubmitHeaders, Amazon.`Selling Partner`.DeliveryShipmentInvoicing.SubmitInvoiceResponse>
        }
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice: HTTP.Interface {}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "delivery/2022-07-01/invoice"
        HTTP.Query.form(AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.SubmitQuery.self)
        HTTP.Body.json(AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Reply.SubmitHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.DeliveryShipmentInvoicing.SubmitInvoiceResponse.Codec>
            >,
            Amazon.`Selling Partner`.DeliveryShipmentInvoicing.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Reply.SubmitHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.DeliveryShipmentInvoicing.SubmitInvoiceResponse.coder)
            ),
            or: Amazon.`Selling Partner`.DeliveryShipmentInvoicing.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice {
    public enum Request {}
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SubmitQuery: Hashable, Sendable, Form.Coded {
        @Named("orderId")
        public var orderId: String?
        @Named("shipmentId")
        public var shipmentId: String?

        public init(orderId: String? = nil, shipmentId: String? = nil) {
            self.orderId = orderId
            self.shipmentId = shipmentId
        }
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        @Named("invoiceContent")
        public var invoiceContent: IETF.RFC.`4648`.Base64.Bytes
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("contentMD5Value")
        public var contentMd5Value: String
        @Named("invoiceType")
        public let invoiceType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit.InvoiceType
        @Named("programType")
        public var programType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit.ProgramType

        public init(
            invoiceContent: IETF.RFC.`4648`.Base64.Bytes,
            marketplaceId: String,
            contentMd5Value: String,
            programType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit.ProgramType
        ) {
            self.invoiceContent = invoiceContent
            self.marketplaceId = marketplaceId
            self.contentMd5Value = contentMd5Value
            self.programType = programType
            self.invoiceType = .outbound
        }

        private init(
            invoiceContent: IETF.RFC.`4648`.Base64.Bytes,
            marketplaceId: String,
            contentMd5Value: String,
            invoiceType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit.InvoiceType,
            programType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit.ProgramType
        ) {
            self.invoiceContent = invoiceContent
            self.marketplaceId = marketplaceId
            self.contentMd5Value = contentMd5Value
            self.invoiceType = invoiceType
            self.programType = programType
        }
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice {
    public enum Reply {}
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Reply {
    public struct SubmitHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit.InvoiceType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit.ProgramType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EasyShip": .easyShip
            case "FbaOnSite": .fbaOnSite
            case "SelfShip": .selfShip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .easyShip: "EasyShip"
        case .fbaOnSite: "FbaOnSite"
        case .selfShip: "SelfShip"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit {
    public enum InvoiceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outbound = "Outbound"
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit {
    public enum ProgramType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case easyShip
        case fbaOnSite
        case selfShip
        case other(String)
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Reply.SubmitHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Reply.SubmitHeaders {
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
