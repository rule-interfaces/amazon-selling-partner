public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorCouponDetailsByCampaign: Hashable, Sendable, JSON.Coded {
        @Named("campaignId")
        public var campaignId: String
        @Named("campaignName")
        public var campaignName: String
        @Named("vendorCode")
        public var vendorCode: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("isSubscribeAndSave")
        public var isSubscribeAndSave: Bool
        @Named("budgetType")
        public var budgetType: Amazon.`Selling Partner`.ReportContents.VendorCouponDetailsByCampaign.BudgetType
        @Named("totalClips")
        public var totalClips: Int64
        @Named("totalRedemptions")
        public var totalRedemptions: Int64
        public var coupons: [Amazon.`Selling Partner`.ReportContents.VendorCouponCouponDetails]
        @Named("currencyCode")
        public var currencyCode: String?
        @Named("totalBudget")
        public var totalBudget: JSON.Decimal?
        @Named("totalBudgetSpent")
        public var totalBudgetSpent: JSON.Decimal?
        @Named("totalBudgetRemaining")
        public var totalBudgetRemaining: JSON.Decimal?

        public init(
            campaignId: String,
            campaignName: String,
            vendorCode: String,
            marketplaceId: String,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isSubscribeAndSave: Bool,
            budgetType: Amazon.`Selling Partner`.ReportContents.VendorCouponDetailsByCampaign.BudgetType,
            totalClips: Int64,
            totalRedemptions: Int64,
            coupons: [Amazon.`Selling Partner`.ReportContents.VendorCouponCouponDetails],
            currencyCode: String? = nil,
            totalBudget: JSON.Decimal? = nil,
            totalBudgetSpent: JSON.Decimal? = nil,
            totalBudgetRemaining: JSON.Decimal? = nil
        ) {
            self.campaignId = campaignId
            self.campaignName = campaignName
            self.vendorCode = vendorCode
            self.marketplaceId = marketplaceId
            self.creationDateTime = creationDateTime
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.isSubscribeAndSave = isSubscribeAndSave
            self.budgetType = budgetType
            self.totalClips = totalClips
            self.totalRedemptions = totalRedemptions
            self.coupons = coupons
            self.currencyCode = currencyCode
            self.totalBudget = totalBudget
            self.totalBudgetSpent = totalBudgetSpent
            self.totalBudgetRemaining = totalBudgetRemaining
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorCouponDetailsByCampaign.BudgetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PER_INDIVIDUAL_COUPON": .perIndividualCoupon
            case "SHARED_BUDGET": .sharedBudget
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .perIndividualCoupon: "PER_INDIVIDUAL_COUPON"
        case .sharedBudget: "SHARED_BUDGET"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorCouponDetailsByCampaign {
    public enum BudgetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perIndividualCoupon
        case sharedBudget
        case other(String)
    }
}
