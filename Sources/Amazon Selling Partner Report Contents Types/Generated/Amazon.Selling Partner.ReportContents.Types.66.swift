public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorCouponCouponDetails: Hashable, Sendable, JSON.Coded {
        @Named("couponId")
        public var couponId: String
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("isOncePerCustomer")
        public var isOncePerCustomer: Bool
        @Named("customerSegment")
        public var customerSegment: String
        public var clips: Int64
        public var redemptions: Int64
        @Named("totalDiscount")
        public var totalDiscount: JSON.Decimal
        @Named("budgetSpent")
        public var budgetSpent: JSON.Decimal
        @Named("budgetPercentageUsed")
        public var budgetPercentageUsed: JSON.Decimal
        public var asins: [Amazon.`Selling Partner`.ReportContents.VendorCouponAsinDetails]
        @Named("promotionsApiMappingId")
        public var promotionsApiMappingId: String?
        public var name: String?
        @Named("websiteMessage")
        public var websiteMessage: String?
        public var budget: JSON.Decimal?
        @Named("budgetRemaining")
        public var budgetRemaining: JSON.Decimal?

        public init(
            couponId: String,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isOncePerCustomer: Bool,
            customerSegment: String,
            clips: Int64,
            redemptions: Int64,
            totalDiscount: JSON.Decimal,
            budgetSpent: JSON.Decimal,
            budgetPercentageUsed: JSON.Decimal,
            asins: [Amazon.`Selling Partner`.ReportContents.VendorCouponAsinDetails],
            promotionsApiMappingId: String? = nil,
            name: String? = nil,
            websiteMessage: String? = nil,
            budget: JSON.Decimal? = nil,
            budgetRemaining: JSON.Decimal? = nil
        ) {
            self.couponId = couponId
            self.startDateTime = startDateTime
            self.endDateTime = endDateTime
            self.isOncePerCustomer = isOncePerCustomer
            self.customerSegment = customerSegment
            self.clips = clips
            self.redemptions = redemptions
            self.totalDiscount = totalDiscount
            self.budgetSpent = budgetSpent
            self.budgetPercentageUsed = budgetPercentageUsed
            self.asins = asins
            self.promotionsApiMappingId = promotionsApiMappingId
            self.name = name
            self.websiteMessage = websiteMessage
            self.budget = budget
            self.budgetRemaining = budgetRemaining
        }
    }
}
