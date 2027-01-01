public import Amazon_Selling_Partner_Replenishment_Types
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

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction
            ) async throws(Amazon.`Selling Partner`.Replenishment.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.Reply.CallAsFunctionHeaders,
                    Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsResponse
                >
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search: HTTP.Interface {}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "replenishment/2022-11-07/sellingPartners/metrics/search"
        HTTP.Body.json(AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.Reply.CallAsFunctionHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Replenishment.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.Reply.CallAsFunctionHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Replenishment.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search {
    public enum RequestValues {}
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("timeInterval")
        public var timeInterval: Amazon.`Selling Partner`.Replenishment.TimeInterval
        @Named("timePeriodType")
        public var timePeriodType: AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.TimePeriodType
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("programTypes")
        public var programTypes: [String]
        @Named("aggregationFrequency")
        public var aggregationFrequency: AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.AggregationFrequency?
        public var metrics: [AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.Metrics]?
        public var filters: Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsRequestFilters?

        public init(
            timeInterval: Amazon.`Selling Partner`.Replenishment.TimeInterval,
            timePeriodType: AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.TimePeriodType,
            marketplaceId: String,
            programTypes: [String],
            aggregationFrequency: AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.AggregationFrequency? = nil,
            metrics: [AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.Metrics]? = nil,
            filters: Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsRequestFilters? = nil
        ) {
            self.timeInterval = timeInterval
            self.timePeriodType = timePeriodType
            self.marketplaceId = marketplaceId
            self.programTypes = programTypes
            self.aggregationFrequency = aggregationFrequency
            self.metrics = metrics
            self.filters = filters
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search {
    public enum Reply {}
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.Reply {
    public struct CallAsFunctionHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.AggregationFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY": .day
            case "WEEK": .week
            case "MONTH": .month
            case "QUARTER": .quarter
            case "YEAR": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "DAY"
        case .week: "WEEK"
        case .month: "MONTH"
        case .quarter: "QUARTER"
        case .year: "YEAR"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.Metrics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHIPPED_SUBSCRIPTION_UNITS": .shippedSubscriptionUnits
            case "TOTAL_SUBSCRIPTIONS_REVENUE": .totalSubscriptionsRevenue
            case "ACTIVE_SUBSCRIPTIONS": .activeSubscriptions
            case "NOT_DELIVERED_DUE_TO_OOS": .notDeliveredDueToOos
            case "SUBSCRIBER_NON_SUBSCRIBER_AVERAGE_REVENUE": .subscriberNonSubscriberAverageRevenue
            case "LOST_REVENUE_DUE_TO_OOS": .lostRevenueDueToOos
            case "SUBSCRIBER_NON_SUBSCRIBER_AVERAGE_REORDERS": .subscriberNonSubscriberAverageReorders
            case "COUPONS_REVENUE_PENETRATION": .couponsRevenuePenetration
            case "REVENUE_BY_DELIVERIES": .revenueByDeliveries
            case "SUBSCRIBER_RETENTION": .subscriberRetention
            case "REVENUE_PENETRATION_BY_SELLER_FUNDING": .revenuePenetrationBySellerFunding
            case "SHARE_OF_COUPON_SUBSCRIPTIONS": .shareOfCouponSubscriptions
            case "SUBSCRIBER_LIFETIME_VALUE_BY_CUSTOMER_SEGMENT": .subscriberLifetimeValueByCustomerSegment
            case "SIGNUP_CONVERSION_BY_SELLER_FUNDING": .signupConversionBySellerFunding
            case "REVENUE_PENETRATION": .revenuePenetration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shippedSubscriptionUnits: "SHIPPED_SUBSCRIPTION_UNITS"
        case .totalSubscriptionsRevenue: "TOTAL_SUBSCRIPTIONS_REVENUE"
        case .activeSubscriptions: "ACTIVE_SUBSCRIPTIONS"
        case .notDeliveredDueToOos: "NOT_DELIVERED_DUE_TO_OOS"
        case .subscriberNonSubscriberAverageRevenue: "SUBSCRIBER_NON_SUBSCRIBER_AVERAGE_REVENUE"
        case .lostRevenueDueToOos: "LOST_REVENUE_DUE_TO_OOS"
        case .subscriberNonSubscriberAverageReorders: "SUBSCRIBER_NON_SUBSCRIBER_AVERAGE_REORDERS"
        case .couponsRevenuePenetration: "COUPONS_REVENUE_PENETRATION"
        case .revenueByDeliveries: "REVENUE_BY_DELIVERIES"
        case .subscriberRetention: "SUBSCRIBER_RETENTION"
        case .revenuePenetrationBySellerFunding: "REVENUE_PENETRATION_BY_SELLER_FUNDING"
        case .shareOfCouponSubscriptions: "SHARE_OF_COUPON_SUBSCRIPTIONS"
        case .subscriberLifetimeValueByCustomerSegment: "SUBSCRIBER_LIFETIME_VALUE_BY_CUSTOMER_SEGMENT"
        case .signupConversionBySellerFunding: "SIGNUP_CONVERSION_BY_SELLER_FUNDING"
        case .revenuePenetration: "REVENUE_PENETRATION"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.TimePeriodType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERFORMANCE": .performance
            case "FORECAST": .forecast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .performance: "PERFORMANCE"
        case .forecast: "FORECAST"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction {
    public enum AggregationFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case quarter
        case year
        case other(String)
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction {
    public enum Metrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shippedSubscriptionUnits
        case totalSubscriptionsRevenue
        case activeSubscriptions
        case notDeliveredDueToOos
        case subscriberNonSubscriberAverageRevenue
        case lostRevenueDueToOos
        case subscriberNonSubscriberAverageReorders
        case couponsRevenuePenetration
        case revenueByDeliveries
        case subscriberRetention
        case revenuePenetrationBySellerFunding
        case shareOfCouponSubscriptions
        case subscriberLifetimeValueByCustomerSegment
        case signupConversionBySellerFunding
        case revenuePenetration
        case other(String)
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction {
    public enum TimePeriodType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case performance
        case forecast
        case other(String)
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.Reply.CallAsFunctionHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.Reply.CallAsFunctionHeaders {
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
