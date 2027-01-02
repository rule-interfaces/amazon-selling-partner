public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionDetailsByPromotion: Hashable, Sendable, JSON.Coded {
        @Named("promotionId")
        public var promotionId: String
        @Named("promotionName")
        public var promotionName: String
        @Named("unitsSold")
        public var unitsSold: Int64
        public var revenue: JSON.Decimal
        @Named("revenueCurrencyCode")
        public var revenueCurrencyCode: String
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var type: Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion.TypeValue
        public var status: Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion.Status
        @Named("creationChannel")
        public var creationChannel: Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion.CreationChannel
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("createdDateTime")
        public var createdDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("includedProducts")
        public var includedProducts: [Amazon.`Selling Partner`.ReportContents.PromotionDetailsByProduct]
        @Named("promotionsApiMappingId")
        public var promotionsApiMappingId: String?
        @Named("vendorCode")
        public var vendorCode: String?
        @Named("merchantId")
        public var merchantId: String?
        @Named("amountSpent")
        public var amountSpent: JSON.Decimal?
        @Named("amountSpentCurrencyCode")
        public var amountSpentCurrencyCode: String?
        @Named("fundingAgreementId")
        public var fundingAgreementId: String?
        @Named("glanceViews")
        public var glanceViews: Int64?

        public init(
            promotionId: String,
            promotionName: String,
            unitsSold: Int64,
            revenue: JSON.Decimal,
            revenueCurrencyCode: String,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion.TypeValue,
            status: Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion.Status,
            creationChannel: Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion.CreationChannel,
            marketplaceId: String,
            createdDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            includedProducts: [Amazon.`Selling Partner`.ReportContents.PromotionDetailsByProduct],
            promotionsApiMappingId: String? = nil,
            vendorCode: String? = nil,
            merchantId: String? = nil,
            amountSpent: JSON.Decimal? = nil,
            amountSpentCurrencyCode: String? = nil,
            fundingAgreementId: String? = nil,
            glanceViews: Int64? = nil
        ) {
            self.promotionId = promotionId
            self.promotionName = promotionName
            self.unitsSold = unitsSold
            self.revenue = revenue
            self.revenueCurrencyCode = revenueCurrencyCode
            self.startDateTime = startDateTime
            self.endDateTime = endDateTime
            self.type = type
            self.status = status
            self.creationChannel = creationChannel
            self.marketplaceId = marketplaceId
            self.createdDateTime = createdDateTime
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.includedProducts = includedProducts
            self.promotionsApiMappingId = promotionsApiMappingId
            self.vendorCode = vendorCode
            self.merchantId = merchantId
            self.amountSpent = amountSpent
            self.amountSpentCurrencyCode = amountSpentCurrencyCode
            self.fundingAgreementId = fundingAgreementId
            self.glanceViews = glanceViews
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BEST_DEAL": .bestDeal
            case "DEAL_OF_THE_DAY": .dealOfTheDay
            case "LIGHTNING_DEAL": .lightningDeal
            case "PRICE_DISCOUNT": .priceDiscount
            case "SALES_DISCOUNT": .salesDiscount
            case "COUPON": .coupon
            case "PROMO_CODE": .promoCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bestDeal: "BEST_DEAL"
        case .dealOfTheDay: "DEAL_OF_THE_DAY"
        case .lightningDeal: "LIGHTNING_DEAL"
        case .priceDiscount: "PRICE_DISCOUNT"
        case .salesDiscount: "SALES_DISCOUNT"
        case .coupon: "COUPON"
        case .promoCode: "PROMO_CODE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "PENDING_APPROVAL": .pendingApproval
            case "NEEDS_YOUR_ATTENTION": .needsYourAttention
            case "CANCELED": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .pendingApproval: "PENDING_APPROVAL"
        case .needsYourAttention: "NEEDS_YOUR_ATTENTION"
        case .canceled: "CANCELED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion.CreationChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SELF-SERVICE": .selfService
            case "FULL-SERVICE": .fullService
            case "AUTOMATED": .automated
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfService: "SELF-SERVICE"
        case .fullService: "FULL-SERVICE"
        case .automated: "AUTOMATED"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bestDeal
        case dealOfTheDay
        case lightningDeal
        case priceDiscount
        case salesDiscount
        case coupon
        case promoCode
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case pendingApproval
        case needsYourAttention
        case canceled
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion {
    public enum CreationChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfService
        case fullService
        case automated
        case manual
        case other(String)
    }
}
