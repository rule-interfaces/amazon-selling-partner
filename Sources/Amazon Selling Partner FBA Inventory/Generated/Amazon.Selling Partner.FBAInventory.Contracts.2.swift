public import Amazon_Selling_Partner_FBA_Inventory_Types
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

extension AmazonSellingPartnerFBAInventoryContracts.API.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inventory: Inventory.Interface, Sendable {
        public protocol Interface {
            func add(
                _ headers: AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.AddHeaders,
                _ request: AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.Add
            ) async throws(Amazon.`Selling Partner`.FBAInventory.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Reply.AddHeaders, Amazon.`Selling Partner`.FBAInventory.AddInventoryResponse>
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory: HTTP.Interface {}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fba/inventory/v1/items/inventory"
        HTTP.Header.record(AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.AddHeaders.self)
        HTTP.Body.json(AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.Add.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Reply.AddHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FBAInventory.AddInventoryResponse.Codec>
            >,
            Amazon.`Selling Partner`.FBAInventory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Reply.AddHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FBAInventory.AddInventoryResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FBAInventory.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory {
    public enum Request {}
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request {
    public struct AddHeaders: Hashable, HTTP.Header.Record {
        public var xAmznIdempotencyToken: String

        public init(xAmznIdempotencyToken: String) {
            self.xAmznIdempotencyToken = xAmznIdempotencyToken
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        @Named("inventoryItems")
        public var inventoryItems: [Amazon.`Selling Partner`.FBAInventory.InventoryItem]?

        public init(inventoryItems: [Amazon.`Selling Partner`.FBAInventory.InventoryItem]? = nil) {
            self.inventoryItems = inventoryItems
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory {
    public enum Reply {}
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Reply {
    public struct AddHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.AddHeaders {
    public static var names: [String] { ["x-amzn-idempotency-token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznIdempotencyToken: values.xAmznIdempotencyToken)
    }

    public var values: Values { .init(xAmznIdempotencyToken: xAmznIdempotencyToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.AddHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-idempotency-token")
        public var xAmznIdempotencyToken: String

        public init(xAmznIdempotencyToken: String) {
            self.xAmznIdempotencyToken = xAmznIdempotencyToken
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Reply.AddHeaders {
    public static var names: [String] { ["x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Reply.AddHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}
