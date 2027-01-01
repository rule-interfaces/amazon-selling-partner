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
import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339

extension AmazonSellingPartnerVendorShipmentsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransportLabels: TransportLabels.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.VendorShipments.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Reply.ListHeaders, Amazon.`Selling Partner`.VendorShipments.GetShipmentLabels>
        }
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels: HTTP.Interface {}

extension AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vendor/shipping/v1/transportLabels"
        HTTP.Query.form(AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.VendorShipments.GetShipmentLabels.Codec>
            >,
            Amazon.`Selling Partner`.VendorShipments.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.VendorShipments.GetShipmentLabels.coder)
            ),
            or: Amazon.`Selling Partner`.VendorShipments.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels {
    public enum Request {}
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Request.ListQuery.SortOrder?
        @Named("nextToken")
        public var nextToken: String?
        @Named("labelCreatedAfter")
        public var labelCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("labelCreatedBefore")
        public var labelCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("buyerReferenceNumber")
        public var buyerReferenceNumber: String?
        @Named("vendorShipmentIdentifier")
        public var vendorShipmentIdentifier: String?
        @Named("sellerWarehouseCode")
        public var sellerWarehouseCode: String?

        public init(
            limit: Int64? = nil,
            sortOrder: AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Request.ListQuery.SortOrder? = nil,
            nextToken: String? = nil,
            labelCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            labelCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            buyerReferenceNumber: String? = nil,
            vendorShipmentIdentifier: String? = nil,
            sellerWarehouseCode: String? = nil
        ) {
            self.limit = limit
            self.sortOrder = sortOrder
            self.nextToken = nextToken
            self.labelCreatedAfter = labelCreatedAfter
            self.labelCreatedBefore = labelCreatedBefore
            self.buyerReferenceNumber = buyerReferenceNumber
            self.vendorShipmentIdentifier = vendorShipmentIdentifier
            self.sellerWarehouseCode = sellerWarehouseCode
        }
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels {
    public enum Reply {}
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Reply.ListHeaders {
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
