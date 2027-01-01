public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions_Types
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

extension AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func get(
                transactionId: String
            ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API.Transactions.Reply.GetHeaders,
                    Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.TransactionStatus
                >
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API.Transactions: HTTP.Interface {}

extension AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API.Transactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vendor/directFulfillment/transactions/2021-12-28/transactions"
        \.transactionId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API.Transactions.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.TransactionStatus.Codec>
            >,
            Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API.Transactions.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.TransactionStatus.coder)
            ),
            or: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API.Transactions {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API.Transactions.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API.Transactions.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API.Transactions.Reply.GetHeaders {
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
