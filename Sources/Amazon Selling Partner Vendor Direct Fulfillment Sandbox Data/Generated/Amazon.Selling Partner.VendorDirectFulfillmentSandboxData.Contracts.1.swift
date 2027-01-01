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
public import JSON
public import JSON_Macros

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            func generate(
                _ request: AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Request.Generate
            ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Reply.GenerateHeaders,
                    Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TransactionReference
                >
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders: HTTP.Interface {}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Generate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vendor/directFulfillment/sandbox/2021-10-28/orders"
        HTTP.Body.json(AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Request.Generate.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Reply.GenerateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TransactionReference.Codec>
            >,
            Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Reply.GenerateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TransactionReference.coder)
            ),
            or: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders {
    public enum Request {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Generate: Hashable, Sendable, JSON.Coded {
        public var orders: [Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.OrderScenarioRequest]?

        public init(orders: [Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.OrderScenarioRequest]? = nil) {
            self.orders = orders
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Reply {
    public struct GenerateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Reply.GenerateHeaders {
    public static var names: [String] { ["x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Reply.GenerateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}
