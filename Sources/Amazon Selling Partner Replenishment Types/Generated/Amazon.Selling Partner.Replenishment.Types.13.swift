import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOfferMetricsResponseOffer: Hashable, Sendable, JSON.Coded {
        public var asin: String?
        public var sku: String?
        @Named("fulfillmentChannelType")
        public var fulfillmentChannelType: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsResponseOffer.FulfillmentChannelType?
        @Named("brandName")
        public var brandName: String?
        @Named("productGroup")
        public var productGroup: String?
        @Named("notDeliveredDueToOOS")
        public var notDeliveredDueToOos: Double?
        @Named("totalSubscriptionsRevenue")
        public var totalSubscriptionsRevenue: JSON.Decimal?
        @Named("shippedSubscriptionUnits")
        public var shippedSubscriptionUnits: Double?
        @Named("activeSubscriptions")
        public var activeSubscriptions: Double?
        @Named("revenuePenetration")
        public var revenuePenetration: Double?
        @Named("lostRevenueDueToOOS")
        public var lostRevenueDueToOos: JSON.Decimal?
        @Named("couponsRevenuePenetration")
        public var couponsRevenuePenetration: Double?
        @Named("shareOfCouponSubscriptions")
        public var shareOfCouponSubscriptions: Double?
        @Named("next30DayTotalSubscriptionsRevenue")
        public var next30DayTotalSubscriptionsRevenue: JSON.Decimal?
        @Named("next60DayTotalSubscriptionsRevenue")
        public var next60DayTotalSubscriptionsRevenue: JSON.Decimal?
        @Named("next90DayTotalSubscriptionsRevenue")
        public var next90DayTotalSubscriptionsRevenue: JSON.Decimal?
        @Named("next30DayShippedSubscriptionUnits")
        public var next30DayShippedSubscriptionUnits: Double?
        @Named("next60DayShippedSubscriptionUnits")
        public var next60DayShippedSubscriptionUnits: Double?
        @Named("next90DayShippedSubscriptionUnits")
        public var next90DayShippedSubscriptionUnits: Double?
        @Named("timeInterval")
        public var timeInterval: Amazon.`Selling Partner`.Replenishment.TimeInterval?
        @Named("currencyCode")
        public var currencyCode: String?

        public init(
            asin: String? = nil,
            sku: String? = nil,
            fulfillmentChannelType: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsResponseOffer.FulfillmentChannelType? = nil,
            brandName: String? = nil,
            productGroup: String? = nil,
            notDeliveredDueToOos: Double? = nil,
            totalSubscriptionsRevenue: JSON.Decimal? = nil,
            shippedSubscriptionUnits: Double? = nil,
            activeSubscriptions: Double? = nil,
            revenuePenetration: Double? = nil,
            lostRevenueDueToOos: JSON.Decimal? = nil,
            couponsRevenuePenetration: Double? = nil,
            shareOfCouponSubscriptions: Double? = nil,
            next30DayTotalSubscriptionsRevenue: JSON.Decimal? = nil,
            next60DayTotalSubscriptionsRevenue: JSON.Decimal? = nil,
            next90DayTotalSubscriptionsRevenue: JSON.Decimal? = nil,
            next30DayShippedSubscriptionUnits: Double? = nil,
            next60DayShippedSubscriptionUnits: Double? = nil,
            next90DayShippedSubscriptionUnits: Double? = nil,
            timeInterval: Amazon.`Selling Partner`.Replenishment.TimeInterval? = nil,
            currencyCode: String? = nil
        ) {
            self.asin = asin
            self.sku = sku
            self.fulfillmentChannelType = fulfillmentChannelType
            self.brandName = brandName
            self.productGroup = productGroup
            self.notDeliveredDueToOos = notDeliveredDueToOos
            self.totalSubscriptionsRevenue = totalSubscriptionsRevenue
            self.shippedSubscriptionUnits = shippedSubscriptionUnits
            self.activeSubscriptions = activeSubscriptions
            self.revenuePenetration = revenuePenetration
            self.lostRevenueDueToOos = lostRevenueDueToOos
            self.couponsRevenuePenetration = couponsRevenuePenetration
            self.shareOfCouponSubscriptions = shareOfCouponSubscriptions
            self.next30DayTotalSubscriptionsRevenue = next30DayTotalSubscriptionsRevenue
            self.next60DayTotalSubscriptionsRevenue = next60DayTotalSubscriptionsRevenue
            self.next90DayTotalSubscriptionsRevenue = next90DayTotalSubscriptionsRevenue
            self.next30DayShippedSubscriptionUnits = next30DayShippedSubscriptionUnits
            self.next60DayShippedSubscriptionUnits = next60DayShippedSubscriptionUnits
            self.next90DayShippedSubscriptionUnits = next90DayShippedSubscriptionUnits
            self.timeInterval = timeInterval
            self.currencyCode = currencyCode
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOfferMetricsResponseOffer.FulfillmentChannelType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON": .amazon
            case "MERCHANT": .merchant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazon: "AMAZON"
        case .merchant: "MERCHANT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOfferMetricsResponseOffer {
    public enum FulfillmentChannelType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case merchant
        case other(String)
    }
}
