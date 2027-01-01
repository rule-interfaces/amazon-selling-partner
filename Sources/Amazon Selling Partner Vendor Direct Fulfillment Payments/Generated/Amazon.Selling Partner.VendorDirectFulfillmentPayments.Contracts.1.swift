public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Payments_Types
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

extension AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            func submit(
                _ request: AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Request.Submit
            ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Reply.SubmitHeaders,
                    Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.SubmitInvoiceResponse
                >
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices: HTTP.Interface {}

extension AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vendor/directFulfillment/payments/v1/invoices"
        HTTP.Body.json(AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Request.Submit.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Reply.SubmitHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.SubmitInvoiceResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Reply.SubmitHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.SubmitInvoiceResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices {
    public enum Request {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        public var invoices: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.InvoiceDetail]?

        public init(invoices: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.InvoiceDetail]? = nil) {
            self.invoices = invoices
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Reply {
    public struct SubmitHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Reply.SubmitHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Reply.SubmitHeaders {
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
