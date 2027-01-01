public import Amazon_Selling_Partner_Shipment_Invoicing_Types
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

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoice: Invoice.Interface, Sendable {
        public protocol Interface {
            var status: AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Status { get }
            func submit(
                shipmentId: String,
                _ request: AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Request.Submit
            ) async throws(Amazon.`Selling Partner`.ShipmentInvoicing.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Reply.SubmitHeaders, Amazon.`Selling Partner`.ShipmentInvoicing.SubmitInvoiceResponse>
        }
    }
}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice: HTTP.Interface {}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fba/outbound/brazil/v0/shipments"
        \.shipmentId
        "invoice"
        HTTP.Body.json(AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Request.Submit.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Reply.SubmitHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ShipmentInvoicing.SubmitInvoiceResponse.Codec>
            >,
            Amazon.`Selling Partner`.ShipmentInvoicing.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Reply.SubmitHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ShipmentInvoicing.SubmitInvoiceResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ShipmentInvoicing.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice {
    public enum Request {}
}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        @Named("InvoiceContent")
        public var invoiceContent: IETF.RFC.`4648`.Base64.Bytes
        @Named("ContentMD5Value")
        public var contentMd5Value: String
        @Named("MarketplaceId")
        public var marketplaceId: String?

        public init(invoiceContent: IETF.RFC.`4648`.Base64.Bytes, contentMd5Value: String, marketplaceId: String? = nil) {
            self.invoiceContent = invoiceContent
            self.contentMd5Value = contentMd5Value
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice {
    public enum Reply {}
}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Reply {
    public struct SubmitHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Reply.SubmitHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Reply.SubmitHeaders {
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
