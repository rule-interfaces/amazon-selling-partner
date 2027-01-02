public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerCouponCouponDetails: Hashable, Sendable, JSON.Coded {
        @Named("couponId")
        public var couponId: String
        @Named("merchantId")
        public var merchantId: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("currencyCode")
        public var currencyCode: String
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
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
        public var asins: [Amazon.`Selling Partner`.ReportContents.SellerCouponAsinDetails]
        @Named("promotionsApiMappingId")
        public var promotionsApiMappingId: String?
        public var name: String?
        @Named("websiteMessage")
        public var websiteMessage: String?
        @Named("discountType")
        public var discountType: Amazon.`Selling Partner`.ReportContents.SellerCouponCouponDetails.DiscountType?
        @Named("discountAmount")
        public var discountAmount: JSON.Decimal?
        public var budget: JSON.Decimal?
        @Named("budgetRemaining")
        public var budgetRemaining: JSON.Decimal?
        public var sales: JSON.Decimal?

        public init(
            couponId: String,
            merchantId: String,
            marketplaceId: String,
            currencyCode: String,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            customerSegment: String,
            clips: Int64,
            redemptions: Int64,
            totalDiscount: JSON.Decimal,
            budgetSpent: JSON.Decimal,
            budgetPercentageUsed: JSON.Decimal,
            asins: [Amazon.`Selling Partner`.ReportContents.SellerCouponAsinDetails],
            promotionsApiMappingId: String? = nil,
            name: String? = nil,
            websiteMessage: String? = nil,
            discountType: Amazon.`Selling Partner`.ReportContents.SellerCouponCouponDetails.DiscountType? = nil,
            discountAmount: JSON.Decimal? = nil,
            budget: JSON.Decimal? = nil,
            budgetRemaining: JSON.Decimal? = nil,
            sales: JSON.Decimal? = nil
        ) {
            self.couponId = couponId
            self.merchantId = merchantId
            self.marketplaceId = marketplaceId
            self.currencyCode = currencyCode
            self.startDateTime = startDateTime
            self.endDateTime = endDateTime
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
            self.discountType = discountType
            self.discountAmount = discountAmount
            self.budget = budget
            self.budgetRemaining = budgetRemaining
            self.sales = sales
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellerCouponCouponDetails.DiscountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERCENT_OFF_LIST_PRICE": .percentOffListPrice
            case "AMOUNT_OFF_LIST_PRICE": .amountOffListPrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percentOffListPrice: "PERCENT_OFF_LIST_PRICE"
        case .amountOffListPrice: "AMOUNT_OFF_LIST_PRICE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellerCouponCouponDetails {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percentOffListPrice
        case amountOffListPrice
        case other(String)
    }
}
