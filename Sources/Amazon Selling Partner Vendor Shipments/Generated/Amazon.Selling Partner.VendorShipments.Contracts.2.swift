public import Amazon_Selling_Partner_Vendor_Shipments_Types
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

extension AmazonSellingPartnerVendorShipmentsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shipments: Shipments.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.VendorShipments.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply.ListHeaders, Amazon.`Selling Partner`.VendorShipments.GetShipmentDetailsResponse>
            func submit(
                _ request: AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.Submit
            ) async throws(Amazon.`Selling Partner`.VendorShipments.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply.SubmitHeaders, Amazon.`Selling Partner`.VendorShipments.SubmitShipmentConfirmationsResponse>
        }
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments: HTTP.Interface {}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vendor/shipping/v1/shipments"
        HTTP.Query.form(AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorShipments.GetShipmentDetailsResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorShipments.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorShipments.GetShipmentDetailsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorShipments.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vendor/shipping/v1/shipments"
        HTTP.Body.json(AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.Submit.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply.SubmitHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorShipments.SubmitShipmentConfirmationsResponse.Codec>
            >,
            Amazon.`Selling Partner`.VendorShipments.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply.SubmitHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorShipments.SubmitShipmentConfirmationsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.VendorShipments.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments {
    public enum Request {}
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.ListQuery.SortOrder?
        @Named("nextToken")
        public var nextToken: String?
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipmentConfirmedBefore")
        public var shipmentConfirmedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipmentConfirmedAfter")
        public var shipmentConfirmedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("packageLabelCreatedBefore")
        public var packageLabelCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("packageLabelCreatedAfter")
        public var packageLabelCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shippedBefore")
        public var shippedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shippedAfter")
        public var shippedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("estimatedDeliveryBefore")
        public var estimatedDeliveryBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("estimatedDeliveryAfter")
        public var estimatedDeliveryAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipmentDeliveryBefore")
        public var shipmentDeliveryBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipmentDeliveryAfter")
        public var shipmentDeliveryAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestedPickUpBefore")
        public var requestedPickUpBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestedPickUpAfter")
        public var requestedPickUpAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("scheduledPickUpBefore")
        public var scheduledPickUpBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("scheduledPickUpAfter")
        public var scheduledPickUpAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("currentShipmentStatus")
        public var currentShipmentStatus: String?
        @Named("vendorShipmentIdentifier")
        public var vendorShipmentIdentifier: String?
        @Named("buyerReferenceNumber")
        public var buyerReferenceNumber: String?
        @Named("buyerWarehouseCode")
        public var buyerWarehouseCode: String?
        @Named("sellerWarehouseCode")
        public var sellerWarehouseCode: String?

        public init(
            limit: Int64? = nil,
            sortOrder: AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.ListQuery.SortOrder? = nil,
            nextToken: String? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentConfirmedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentConfirmedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            packageLabelCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            packageLabelCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shippedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shippedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            estimatedDeliveryBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            estimatedDeliveryAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentDeliveryBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentDeliveryAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestedPickUpBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestedPickUpAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledPickUpBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledPickUpAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentShipmentStatus: String? = nil,
            vendorShipmentIdentifier: String? = nil,
            buyerReferenceNumber: String? = nil,
            buyerWarehouseCode: String? = nil,
            sellerWarehouseCode: String? = nil
        ) {
            self.limit = limit
            self.sortOrder = sortOrder
            self.nextToken = nextToken
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.shipmentConfirmedBefore = shipmentConfirmedBefore
            self.shipmentConfirmedAfter = shipmentConfirmedAfter
            self.packageLabelCreatedBefore = packageLabelCreatedBefore
            self.packageLabelCreatedAfter = packageLabelCreatedAfter
            self.shippedBefore = shippedBefore
            self.shippedAfter = shippedAfter
            self.estimatedDeliveryBefore = estimatedDeliveryBefore
            self.estimatedDeliveryAfter = estimatedDeliveryAfter
            self.shipmentDeliveryBefore = shipmentDeliveryBefore
            self.shipmentDeliveryAfter = shipmentDeliveryAfter
            self.requestedPickUpBefore = requestedPickUpBefore
            self.requestedPickUpAfter = requestedPickUpAfter
            self.scheduledPickUpBefore = scheduledPickUpBefore
            self.scheduledPickUpAfter = scheduledPickUpAfter
            self.currentShipmentStatus = currentShipmentStatus
            self.vendorShipmentIdentifier = vendorShipmentIdentifier
            self.buyerReferenceNumber = buyerReferenceNumber
            self.buyerWarehouseCode = buyerWarehouseCode
            self.sellerWarehouseCode = sellerWarehouseCode
        }
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        public var shipments: [Amazon.`Selling Partner`.VendorShipments.Shipment]?

        public init(shipments: [Amazon.`Selling Partner`.VendorShipments.Shipment]? = nil) {
            self.shipments = shipments
        }
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply {
    public struct SubmitHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply.ListHeaders {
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

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply.SubmitHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply.SubmitHeaders {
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
