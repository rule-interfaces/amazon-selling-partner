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

extension AmazonSellingPartnerFBAInventoryContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var inventory: AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory { get }
            func create(
                _ request: AmazonSellingPartnerFBAInventoryContracts.API.Items.Request.Create
            ) async throws(Amazon.`Selling Partner`.FBAInventory.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply.CreateHeaders, Amazon.`Selling Partner`.FBAInventory.CreateInventoryItemResponse>
            func delete(
                sellerSku: String,
                _ query: AmazonSellingPartnerFBAInventoryContracts.API.Items.Request.DeleteQuery
            ) async throws(Amazon.`Selling Partner`.FBAInventory.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply.DeleteHeaders, Amazon.`Selling Partner`.FBAInventory.DeleteInventoryItemResponse>
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items: HTTP.Interface {}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fba/inventory/v1/items"
        HTTP.Body.json(AmazonSellingPartnerFBAInventoryContracts.API.Items.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FBAInventory.CreateInventoryItemResponse.Codec>
            >,
            Amazon.`Selling Partner`.FBAInventory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FBAInventory.CreateInventoryItemResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FBAInventory.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "fba/inventory/v1/items"
        \.sellerSku
        HTTP.Query.form(AmazonSellingPartnerFBAInventoryContracts.API.Items.Request.DeleteQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FBAInventory.DeleteInventoryItemResponse.Codec>
            >,
            Amazon.`Selling Partner`.FBAInventory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FBAInventory.DeleteInventoryItemResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FBAInventory.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items {
    public enum Request {}
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sellerSku")
        public var sellerSku: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("productName")
        public var productName: String

        public init(sellerSku: String, marketplaceId: String, productName: String) {
            self.sellerSku = sellerSku
            self.marketplaceId = marketplaceId
            self.productName = productName
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items {
    public enum Reply {}
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply.DeleteHeaders {
    public static var names: [String] { ["x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRequestId: String? = nil) {
            self.xAmznRequestId = xAmznRequestId
        }
    }
}
