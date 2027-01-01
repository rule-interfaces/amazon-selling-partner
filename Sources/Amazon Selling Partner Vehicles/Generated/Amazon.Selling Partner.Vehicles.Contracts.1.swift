public import Amazon_Selling_Partner_Vehicles_Types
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
import JSON
import JSON_Decimal

extension AmazonSellingPartnerVehiclesContracts.API.Automotive {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vehicles: Vehicles.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Vehicles.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Reply.ListHeaders, Amazon.`Selling Partner`.Vehicles.VehiclesResponse>
        }
    }
}

extension AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles: HTTP.Interface {}

extension AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "catalog/2024-11-01/automotive/vehicles"
        HTTP.Query.form(AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Vehicles.VehiclesResponse.Codec>
            >,
            Amazon.`Selling Partner`.Vehicles.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Vehicles.VehiclesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Vehicles.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles {
    public enum Request {}
}

extension AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("vehicleType")
        public var vehicleType: AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Request.ListQuery.VehicleType
        @Named("pageToken")
        public var pageToken: String?
        @Named("updatedAfter")
        public var updatedAfter: String?

        public init(
            marketplaceId: String,
            vehicleType: AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Request.ListQuery.VehicleType,
            pageToken: String? = nil,
            updatedAfter: String? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.vehicleType = vehicleType
            self.pageToken = pageToken
            self.updatedAfter = updatedAfter
        }
    }
}

extension AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles {
    public enum Reply {}
}

extension AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Request.ListQuery.VehicleType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Request.ListQuery {
    public enum VehicleType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case car = "CAR"
        case motorbike = "MOTORBIKE"
    }
}

extension AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Reply.ListHeaders {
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
