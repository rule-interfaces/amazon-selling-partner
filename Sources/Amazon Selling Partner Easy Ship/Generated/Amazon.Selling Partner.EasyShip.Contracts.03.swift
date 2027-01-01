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

extension AmazonSellingPartnerEasyShipContracts.API.Packages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create
            ) async throws(Amazon.`Selling Partner`.EasyShip.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Reply.CreateHeaders, Amazon.`Selling Partner`.EasyShip.CreateScheduledPackagesResponse>
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk: HTTP.Interface {}

extension AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "easyShip/2022-03-23/packages/bulk"
        HTTP.Body.json(AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.EasyShip.CreateScheduledPackagesResponse.Codec>
            >,
            Amazon.`Selling Partner`.EasyShip.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.EasyShip.CreateScheduledPackagesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.EasyShip.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk {
    public enum Request {}
}

extension AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("orderScheduleDetailsList")
        public var orderScheduleDetailsList: [Amazon.`Selling Partner`.EasyShip.OrderScheduleDetails]
        @Named("labelFormat")
        public var labelFormat: AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create.LabelFormat

        public init(
            marketplaceId: String,
            orderScheduleDetailsList: [Amazon.`Selling Partner`.EasyShip.OrderScheduleDetails],
            labelFormat: AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create.LabelFormat
        ) {
            self.marketplaceId = marketplaceId
            self.orderScheduleDetailsList = orderScheduleDetailsList
            self.labelFormat = labelFormat
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk {
    public enum Reply {}
}

extension AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create.LabelFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PDF": .pdf
            case "ZPL": .zpl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pdf: "PDF"
        case .zpl: "ZPL"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create {
    public enum LabelFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdf
        case zpl
        case other(String)
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Reply.CreateHeaders {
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
