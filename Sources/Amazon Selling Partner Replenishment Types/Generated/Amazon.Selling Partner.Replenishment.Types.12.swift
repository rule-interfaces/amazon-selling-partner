import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSellingPartnerMetricsResponseMetric: Hashable, Sendable, JSON.Coded {
        @Named("notDeliveredDueToOOS")
        public var notDeliveredDueToOos: Double?
        @Named("totalSubscriptionsRevenue")
        public var totalSubscriptionsRevenue: JSON.Decimal?
        @Named("shippedSubscriptionUnits")
        public var shippedSubscriptionUnits: Double?
        @Named("activeSubscriptions")
        public var activeSubscriptions: Double?
        @Named("subscriberAverageRevenue")
        public var subscriberAverageRevenue: JSON.Decimal?
        @Named("nonSubscriberAverageRevenue")
        public var nonSubscriberAverageRevenue: JSON.Decimal?
        @Named("lostRevenueDueToOOS")
        public var lostRevenueDueToOos: JSON.Decimal?
        @Named("subscriberAverageReorders")
        public var subscriberAverageReorders: Double?
        @Named("nonSubscriberAverageReorders")
        public var nonSubscriberAverageReorders: Double?
        @Named("couponsRevenuePenetration")
        public var couponsRevenuePenetration: Double?
        @Named("revenueFromSubscriptionsWithMultipleDeliveries")
        public var revenueFromSubscriptionsWithMultipleDeliveries: JSON.Decimal?
        @Named("revenueFromActiveSubscriptionsWithSingleDelivery")
        public var revenueFromActiveSubscriptionsWithSingleDelivery: JSON.Decimal?
        @Named("revenueFromCancelledSubscriptionsAfterSingleDelivery")
        public var revenueFromCancelledSubscriptionsAfterSingleDelivery: JSON.Decimal?
        @Named("subscriberRetentionFor30Days")
        public var subscriberRetentionFor30Days: Double?
        @Named("subscriberRetentionFor90Days")
        public var subscriberRetentionFor90Days: Double?
        @Named("revenuePenetrationFor0PercentSellerFunding")
        public var revenuePenetrationFor0PercentSellerFunding: Double?
        @Named("revenuePenetrationFor5PercentSellerFunding")
        public var revenuePenetrationFor5PercentSellerFunding: Double?
        @Named("revenuePenetrationFor10PercentSellerFunding")
        public var revenuePenetrationFor10PercentSellerFunding: Double?
        @Named("revenuePenetrationFor5PlusPercentSellerFunding")
        public var revenuePenetrationFor5PlusPercentSellerFunding: Double?
        @Named("shareOfCouponSubscriptions")
        public var shareOfCouponSubscriptions: Double?
        @Named("nonSubscriberLifeTimeValueFromOTP")
        public var nonSubscriberLifeTimeValueFromOtp: JSON.Decimal?
        @Named("lostSubscriberLifeTimeValueFromOTP")
        public var lostSubscriberLifeTimeValueFromOtp: JSON.Decimal?
        @Named("lostSubscriberLifeTimeValueFromSNS")
        public var lostSubscriberLifeTimeValueFromSns: JSON.Decimal?
        @Named("growingSubscriberLifeTimeValueFromOTP")
        public var growingSubscriberLifeTimeValueFromOtp: JSON.Decimal?
        @Named("growingSubscriberLifeTimeValueFromSNS")
        public var growingSubscriberLifeTimeValueFromSns: JSON.Decimal?
        @Named("establishedSubscriberLifeTimeValueFromOTP")
        public var establishedSubscriberLifeTimeValueFromOtp: JSON.Decimal?
        @Named("establishedSubscriberLifeTimeValueFromSNS")
        public var establishedSubscriberLifeTimeValueFromSns: JSON.Decimal?
        @Named("signupConversionFor0PercentSellerFunding")
        public var signupConversionFor0PercentSellerFunding: Double?
        @Named("signupConversionFor5PercentSellerFunding")
        public var signupConversionFor5PercentSellerFunding: Double?
        @Named("signupConversionFor10PercentSellerFunding")
        public var signupConversionFor10PercentSellerFunding: Double?
        @Named("signupConversionFor5PlusPercentSellerFunding")
        public var signupConversionFor5PlusPercentSellerFunding: Double?
        @Named("revenuePenetration")
        public var revenuePenetration: Double?
        @Named("timeInterval")
        public var timeInterval: Amazon.`Selling Partner`.Replenishment.TimeInterval?
        @Named("currencyCode")
        public var currencyCode: String?

        public init(
            notDeliveredDueToOos: Double? = nil,
            totalSubscriptionsRevenue: JSON.Decimal? = nil,
            shippedSubscriptionUnits: Double? = nil,
            activeSubscriptions: Double? = nil,
            subscriberAverageRevenue: JSON.Decimal? = nil,
            nonSubscriberAverageRevenue: JSON.Decimal? = nil,
            lostRevenueDueToOos: JSON.Decimal? = nil,
            subscriberAverageReorders: Double? = nil,
            nonSubscriberAverageReorders: Double? = nil,
            couponsRevenuePenetration: Double? = nil,
            revenueFromSubscriptionsWithMultipleDeliveries: JSON.Decimal? = nil,
            revenueFromActiveSubscriptionsWithSingleDelivery: JSON.Decimal? = nil,
            revenueFromCancelledSubscriptionsAfterSingleDelivery: JSON.Decimal? = nil,
            subscriberRetentionFor30Days: Double? = nil,
            subscriberRetentionFor90Days: Double? = nil,
            revenuePenetrationFor0PercentSellerFunding: Double? = nil,
            revenuePenetrationFor5PercentSellerFunding: Double? = nil,
            revenuePenetrationFor10PercentSellerFunding: Double? = nil,
            revenuePenetrationFor5PlusPercentSellerFunding: Double? = nil,
            shareOfCouponSubscriptions: Double? = nil,
            nonSubscriberLifeTimeValueFromOtp: JSON.Decimal? = nil,
            lostSubscriberLifeTimeValueFromOtp: JSON.Decimal? = nil,
            lostSubscriberLifeTimeValueFromSns: JSON.Decimal? = nil,
            growingSubscriberLifeTimeValueFromOtp: JSON.Decimal? = nil,
            growingSubscriberLifeTimeValueFromSns: JSON.Decimal? = nil,
            establishedSubscriberLifeTimeValueFromOtp: JSON.Decimal? = nil,
            establishedSubscriberLifeTimeValueFromSns: JSON.Decimal? = nil,
            signupConversionFor0PercentSellerFunding: Double? = nil,
            signupConversionFor5PercentSellerFunding: Double? = nil,
            signupConversionFor10PercentSellerFunding: Double? = nil,
            signupConversionFor5PlusPercentSellerFunding: Double? = nil,
            revenuePenetration: Double? = nil,
            timeInterval: Amazon.`Selling Partner`.Replenishment.TimeInterval? = nil,
            currencyCode: String? = nil
        ) {
            self.notDeliveredDueToOos = notDeliveredDueToOos
            self.totalSubscriptionsRevenue = totalSubscriptionsRevenue
            self.shippedSubscriptionUnits = shippedSubscriptionUnits
            self.activeSubscriptions = activeSubscriptions
            self.subscriberAverageRevenue = subscriberAverageRevenue
            self.nonSubscriberAverageRevenue = nonSubscriberAverageRevenue
            self.lostRevenueDueToOos = lostRevenueDueToOos
            self.subscriberAverageReorders = subscriberAverageReorders
            self.nonSubscriberAverageReorders = nonSubscriberAverageReorders
            self.couponsRevenuePenetration = couponsRevenuePenetration
            self.revenueFromSubscriptionsWithMultipleDeliveries = revenueFromSubscriptionsWithMultipleDeliveries
            self.revenueFromActiveSubscriptionsWithSingleDelivery = revenueFromActiveSubscriptionsWithSingleDelivery
            self.revenueFromCancelledSubscriptionsAfterSingleDelivery = revenueFromCancelledSubscriptionsAfterSingleDelivery
            self.subscriberRetentionFor30Days = subscriberRetentionFor30Days
            self.subscriberRetentionFor90Days = subscriberRetentionFor90Days
            self.revenuePenetrationFor0PercentSellerFunding = revenuePenetrationFor0PercentSellerFunding
            self.revenuePenetrationFor5PercentSellerFunding = revenuePenetrationFor5PercentSellerFunding
            self.revenuePenetrationFor10PercentSellerFunding = revenuePenetrationFor10PercentSellerFunding
            self.revenuePenetrationFor5PlusPercentSellerFunding = revenuePenetrationFor5PlusPercentSellerFunding
            self.shareOfCouponSubscriptions = shareOfCouponSubscriptions
            self.nonSubscriberLifeTimeValueFromOtp = nonSubscriberLifeTimeValueFromOtp
            self.lostSubscriberLifeTimeValueFromOtp = lostSubscriberLifeTimeValueFromOtp
            self.lostSubscriberLifeTimeValueFromSns = lostSubscriberLifeTimeValueFromSns
            self.growingSubscriberLifeTimeValueFromOtp = growingSubscriberLifeTimeValueFromOtp
            self.growingSubscriberLifeTimeValueFromSns = growingSubscriberLifeTimeValueFromSns
            self.establishedSubscriberLifeTimeValueFromOtp = establishedSubscriberLifeTimeValueFromOtp
            self.establishedSubscriberLifeTimeValueFromSns = establishedSubscriberLifeTimeValueFromSns
            self.signupConversionFor0PercentSellerFunding = signupConversionFor0PercentSellerFunding
            self.signupConversionFor5PercentSellerFunding = signupConversionFor5PercentSellerFunding
            self.signupConversionFor10PercentSellerFunding = signupConversionFor10PercentSellerFunding
            self.signupConversionFor5PlusPercentSellerFunding = signupConversionFor5PlusPercentSellerFunding
            self.revenuePenetration = revenuePenetration
            self.timeInterval = timeInterval
            self.currencyCode = currencyCode
        }
    }
}
