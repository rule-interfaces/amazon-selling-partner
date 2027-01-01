public import Amazon_Selling_Partner_Invoices_Types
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

extension AmazonSellingPartnerInvoicesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GovernmentInvoiceRequests: GovernmentInvoiceRequests.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.GetQueryHeaders, Amazon.`Selling Partner`.Invoices.GovernmentInvoiceStatusResponse>
            func create(
                _ request: AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request.Create
            ) async throws(Amazon.`Selling Partner`.Invoices.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.CreateHeaders, HTTP.Reply.Nothing>
            func get(
                shipmentId: String,
                _ query: AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request.GetShipmentIdQuery
            ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.GetShipmentIdHeaders, Amazon.`Selling Partner`.Invoices.GovtInvoiceDocumentResponse>
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests: HTTP.Interface {}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tax/invoices/2024-06-19/governmentInvoiceRequests"
        HTTP.Query.form(AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.GetQueryHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Invoices.GovernmentInvoiceStatusResponse.Codec>
            >,
            Amazon.`Selling Partner`.Invoices.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.GetQueryHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Invoices.GovernmentInvoiceStatusResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Invoices.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tax/invoices/2024-06-19/governmentInvoiceRequests"
        HTTP.Body.json(AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.CreateHeaders>, HTTP.Reply.Nothing>,
            Amazon.`Selling Partner`.Invoices.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.CreateHeaders.self), HTTP.Reply.Nothing()),
            or: Amazon.`Selling Partner`.Invoices.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.GetShipmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tax/invoices/2024-06-19/governmentInvoiceRequests"
        \.shipmentId
        HTTP.Query.form(AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request.GetShipmentIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.GetShipmentIdHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Invoices.GovtInvoiceDocumentResponse.Codec>
            >,
            Amazon.`Selling Partner`.Invoices.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.GetShipmentIdHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Invoices.GovtInvoiceDocumentResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Invoices.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests {
    public enum Request {}
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("transactionType")
        public var transactionType: String
        @Named("shipmentId")
        public var shipmentId: String
        @Named("invoiceType")
        public var invoiceType: String
        @Named("inboundPlanId")
        public var inboundPlanId: String?

        public init(marketplaceId: String, transactionType: String, shipmentId: String, invoiceType: String, inboundPlanId: String? = nil) {
            self.marketplaceId = marketplaceId
            self.transactionType = transactionType
            self.shipmentId = shipmentId
            self.invoiceType = invoiceType
            self.inboundPlanId = inboundPlanId
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("invoiceType")
        public var invoiceType: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("shipmentId")
        public var shipmentId: String
        @Named("transactionType")
        public var transactionType: String
        public var contexts: [Amazon.`Selling Partner`.Invoices.CarrierDetailsContext]?
        @Named("inboundPlanId")
        public var inboundPlanId: String?

        public init(
            invoiceType: String,
            marketplaceId: String,
            shipmentId: String,
            transactionType: String,
            contexts: [Amazon.`Selling Partner`.Invoices.CarrierDetailsContext]? = nil,
            inboundPlanId: String? = nil
        ) {
            self.invoiceType = invoiceType
            self.marketplaceId = marketplaceId
            self.shipmentId = shipmentId
            self.transactionType = transactionType
            self.contexts = contexts
            self.inboundPlanId = inboundPlanId
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetShipmentIdQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("transactionType")
        public var transactionType: String
        @Named("invoiceType")
        public var invoiceType: String
        @Named("inboundPlanId")
        public var inboundPlanId: String?
        @Named("fileFormat")
        public var fileFormat: String?

        public init(marketplaceId: String, transactionType: String, invoiceType: String, inboundPlanId: String? = nil, fileFormat: String? = nil) {
            self.marketplaceId = marketplaceId
            self.transactionType = transactionType
            self.invoiceType = invoiceType
            self.inboundPlanId = inboundPlanId
            self.fileFormat = fileFormat
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests {
    public enum Reply {}
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply {
    public struct GetQueryHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply {
    public struct GetShipmentIdHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.GetQueryHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.GetQueryHeaders {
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

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.CreateHeaders {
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

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.GetShipmentIdHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.GetShipmentIdHeaders {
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
