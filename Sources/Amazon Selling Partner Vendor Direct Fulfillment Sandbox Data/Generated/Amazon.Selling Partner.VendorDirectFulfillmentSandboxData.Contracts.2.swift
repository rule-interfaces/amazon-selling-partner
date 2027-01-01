public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Sandbox_Data_Types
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
import JSON

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func get(
                transactionId: String
            ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions.Reply.GetHeaders,
                    Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TransactionStatus
                >
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions: HTTP.Interface {}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vendor/directFulfillment/sandbox/2021-10-28/transactions"
        \.transactionId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TransactionStatus.Codec>
            >,
            Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TransactionStatus.coder)
            ),
            or: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}
