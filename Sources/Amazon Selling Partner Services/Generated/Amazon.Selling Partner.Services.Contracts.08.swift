public import Amazon_Selling_Partner_Services_Types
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

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Range: Range.Interface, Sendable {
        public protocol Interface {
            func get(
                resourceId: String,
                _ query: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request.GetQuery,
                _ request: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request.Get
            ) async throws(Amazon.`Selling Partner`.Services.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Reply.GetHeaders, Amazon.`Selling Partner`.Services.RangeSlotCapacity>
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range: HTTP.Interface {}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "service/v1/serviceResources"
        \.resourceId
        "capacity/range"
        HTTP.Query.form(AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request.GetQuery.self)
        HTTP.Body.json(AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Services.RangeSlotCapacity.Codec>
            >,
            Amazon.`Selling Partner`.Services.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Services.RangeSlotCapacity.coder)
            ),
            or: Amazon.`Selling Partner`.Services.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range {
    public enum Request {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>, nextPageToken: String? = nil) {
            self.marketplaceIds = marketplaceIds
            self.nextPageToken = nextPageToken
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("capacityTypes")
        public var capacityTypes: [AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request.Get.CapacityTypes]?

        public init(
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            capacityTypes: [AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request.Get.CapacityTypes]? = nil
        ) {
            self.startDateTime = startDateTime
            self.endDateTime = endDateTime
            self.capacityTypes = capacityTypes
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range {
    public enum Reply {}
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request.Get.CapacityTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCHEDULED_CAPACITY": .scheduledCapacity
            case "AVAILABLE_CAPACITY": .availableCapacity
            case "ENCUMBERED_CAPACITY": .encumberedCapacity
            case "RESERVED_CAPACITY": .reservedCapacity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduledCapacity: "SCHEDULED_CAPACITY"
        case .availableCapacity: "AVAILABLE_CAPACITY"
        case .encumberedCapacity: "ENCUMBERED_CAPACITY"
        case .reservedCapacity: "RESERVED_CAPACITY"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request.Get {
    public enum CapacityTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduledCapacity
        case availableCapacity
        case encumberedCapacity
        case reservedCapacity
        case other(String)
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Reply.GetHeaders {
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
