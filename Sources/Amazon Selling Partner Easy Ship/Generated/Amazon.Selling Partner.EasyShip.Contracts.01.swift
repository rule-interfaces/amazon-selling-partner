public import Amazon_Selling_Partner_Easy_Ship_Types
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

extension AmazonSellingPartnerEasyShipContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeSlot: TimeSlot.Interface, Sendable {
        public protocol Interface {
            func list(
                _ request: AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Request.List
            ) async throws(Amazon.`Selling Partner`.EasyShip.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Reply.ListHeaders, Amazon.`Selling Partner`.EasyShip.ListHandoverSlotsResponse>
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.TimeSlot: HTTP.Interface {}

extension AmazonSellingPartnerEasyShipContracts.API.TimeSlot.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "easyShip/2022-03-23/timeSlot"
        HTTP.Body.json(AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Request.List.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.EasyShip.ListHandoverSlotsResponse.Codec>
            >,
            Amazon.`Selling Partner`.EasyShip.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.EasyShip.ListHandoverSlotsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.EasyShip.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.TimeSlot {
    public enum Request {}
}

extension AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("amazonOrderId")
        public var amazonOrderId: String
        @Named("packageDimensions")
        public var packageDimensions: Amazon.`Selling Partner`.EasyShip.Dimensions
        @Named("packageWeight")
        public var packageWeight: Amazon.`Selling Partner`.EasyShip.Weight

        public init(marketplaceId: String, amazonOrderId: String, packageDimensions: Amazon.`Selling Partner`.EasyShip.Dimensions, packageWeight: Amazon.`Selling Partner`.EasyShip.Weight) {
            self.marketplaceId = marketplaceId
            self.amazonOrderId = amazonOrderId
            self.packageDimensions = packageDimensions
            self.packageWeight = packageWeight
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.TimeSlot {
    public enum Reply {}
}

extension AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Reply.ListHeaders {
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
