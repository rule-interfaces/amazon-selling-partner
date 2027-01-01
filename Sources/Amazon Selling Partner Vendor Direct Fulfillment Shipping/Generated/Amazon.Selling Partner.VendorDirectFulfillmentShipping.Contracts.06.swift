public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types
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

extension AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContainerLabel: ContainerLabel.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Request.Create
            ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Reply.CreateHeaders,
                    Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.CreateContainerLabelResponse
                >
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel: HTTP.Interface {}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vendor/directFulfillment/shipping/2021-12-28/containerLabel"
        HTTP.Body.json(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.CreateContainerLabelResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.CreateContainerLabelResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel {
    public enum Request {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("carrierId")
        public let carrierId: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Request.Create.CarrierId
        @Named("vendorContainerId")
        public var vendorContainerId: String
        public var packages: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Package]

        public init(
            sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
            vendorContainerId: String,
            packages: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Package]
        ) {
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.vendorContainerId = vendorContainerId
            self.packages = packages
            self.carrierId = .swa
        }

        private init(
            sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
            carrierId: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Request.Create.CarrierId,
            vendorContainerId: String,
            packages: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Package]
        ) {
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.carrierId = carrierId
            self.vendorContainerId = vendorContainerId
            self.packages = packages
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Request.Create.CarrierId {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Request.Create {
    public enum CarrierId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case swa = "SWA"
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Reply.CreateHeaders {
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
