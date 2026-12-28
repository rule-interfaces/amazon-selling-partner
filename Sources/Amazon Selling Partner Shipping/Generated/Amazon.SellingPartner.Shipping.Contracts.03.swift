public import Amazon_Selling_Partner_Shipping_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AmazonSellingPartnerShippingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PurchaseShipment: PurchaseShipment.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues.CallAsFunction
            ) async throws(Amazon.SellingPartner.Shipping.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.PurchaseShipment.Reply.CallAsFunctionHeaders, Amazon.SellingPartner.Shipping.PurchaseShipmentResponse>
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.PurchaseShipment: HTTP.Interface {}

extension AmazonSellingPartnerShippingContracts.API.PurchaseShipment.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "shipping/v1/purchaseShipment"
        HTTP.Body.json(AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerShippingContracts.API.PurchaseShipment.Reply.CallAsFunctionHeaders>,
                HTTP.Reply.JSON<Amazon.SellingPartner.Shipping.PurchaseShipmentResponse.Codec>
            >,
            Amazon.SellingPartner.Shipping.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerShippingContracts.API.PurchaseShipment.Reply.CallAsFunctionHeaders.self),
                HTTP.Reply.JSON(Amazon.SellingPartner.Shipping.PurchaseShipmentResponse.coder)
            ),
            or: Amazon.SellingPartner.Shipping.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerShippingContracts.API.PurchaseShipment {
    public enum RequestValues {}
}

extension AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("clientReferenceId")
        public var clientReferenceId: String
        @Named("shipTo")
        public var shipTo: Amazon.SellingPartner.Shipping.Address
        @Named("shipFrom")
        public var shipFrom: Amazon.SellingPartner.Shipping.Address
        @Named("serviceType")
        public var serviceType: AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues.CallAsFunction.ServiceType
        public var containers: [Amazon.SellingPartner.Shipping.Container]
        @Named("labelSpecification")
        public var labelSpecification: Amazon.SellingPartner.Shipping.LabelSpecification
        @Named("shipDate")
        public var shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            clientReferenceId: String,
            shipTo: Amazon.SellingPartner.Shipping.Address,
            shipFrom: Amazon.SellingPartner.Shipping.Address,
            serviceType: AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues.CallAsFunction.ServiceType,
            containers: [Amazon.SellingPartner.Shipping.Container],
            labelSpecification: Amazon.SellingPartner.Shipping.LabelSpecification,
            shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.clientReferenceId = clientReferenceId
            self.shipTo = shipTo
            self.shipFrom = shipFrom
            self.serviceType = serviceType
            self.containers = containers
            self.labelSpecification = labelSpecification
            self.shipDate = shipDate
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.PurchaseShipment {
    public enum Reply {}
}

extension AmazonSellingPartnerShippingContracts.API.PurchaseShipment.Reply {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues.CallAsFunction.ServiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Amazon Shipping Ground": .amazonShippingGround
            case "Amazon Shipping Standard": .amazonShippingStandard
            case "Amazon Shipping Premium": .amazonShippingPremium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazonShippingGround: "Amazon Shipping Ground"
        case .amazonShippingStandard: "Amazon Shipping Standard"
        case .amazonShippingPremium: "Amazon Shipping Premium"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues.CallAsFunction {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonShippingGround
        case amazonShippingStandard
        case amazonShippingPremium
        case other(String)
    }
}

extension AmazonSellingPartnerShippingContracts.API.PurchaseShipment.Reply.CallAsFunctionHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerShippingContracts.API.PurchaseShipment.Reply.CallAsFunctionHeaders {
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
