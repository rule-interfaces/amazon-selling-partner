public import Amazon_Selling_Partner_Sales_Types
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

extension AmazonSellingPartnerSalesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrderMetrics: OrderMetrics.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Sales.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSalesContracts.API.OrderMetrics.Reply.ListHeaders, Amazon.`Selling Partner`.Sales.GetOrderMetricsResponse>
        }
    }
}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics: HTTP.Interface {}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "sales/v1/orderMetrics"
        HTTP.Query.form(AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSalesContracts.API.OrderMetrics.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Sales.GetOrderMetricsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Sales.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSalesContracts.API.OrderMetrics.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Sales.GetOrderMetricsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Sales.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics {
    public enum Request {}
}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Sales.Joined<String>
        public var interval: String
        public var granularity: AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.Granularity
        @Named("granularityTimeZone")
        public var granularityTimeZone: String?
        @Named("buyerType")
        public var buyerType: AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.BuyerType?
        @Named("fulfillmentNetwork")
        public var fulfillmentNetwork: String?
        @Named("firstDayOfWeek")
        public var firstDayOfWeek: AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.FirstDayOfWeek?
        public var asin: String?
        public var sku: String?
        @Named("amazonProgram")
        public var amazonProgram: String?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.Sales.Joined<String>,
            interval: String,
            granularity: AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.Granularity,
            granularityTimeZone: String? = nil,
            buyerType: AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.BuyerType? = nil,
            fulfillmentNetwork: String? = nil,
            firstDayOfWeek: AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.FirstDayOfWeek? = nil,
            asin: String? = nil,
            sku: String? = nil,
            amazonProgram: String? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.interval = interval
            self.granularity = granularity
            self.granularityTimeZone = granularityTimeZone
            self.buyerType = buyerType
            self.fulfillmentNetwork = fulfillmentNetwork
            self.firstDayOfWeek = firstDayOfWeek
            self.asin = asin
            self.sku = sku
            self.amazonProgram = amazonProgram
        }
    }
}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics {
    public enum Reply {}
}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.Granularity {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.BuyerType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.FirstDayOfWeek {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour = "Hour"
        case day = "Day"
        case week = "Week"
        case month = "Month"
        case year = "Year"
        case total = "Total"
    }
}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery {
    public enum BuyerType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b2b = "B2B"
        case b2c = "B2C"
        case all = "All"
    }
}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery {
    public enum FirstDayOfWeek: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case monday = "Monday"
        case sunday = "Sunday"
    }
}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSalesContracts.API.OrderMetrics.Reply.ListHeaders {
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
