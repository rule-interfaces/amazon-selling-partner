public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LatestRevision: Hashable, Sendable, JSON.Coded {
        @Named("promotionTitle")
        public var promotionTitle: String
        public var selection: Amazon.SellingPartner.Promotions.Selection
        public var schedule: Amazon.SellingPartner.Promotions.Schedule
        @Named("createdDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("promotionId")
        public var promotionId: String
        @Named("promotionType")
        public var promotionType: Amazon.SellingPartner.Promotions.LatestRevision.PromotionType
        @Named("trackingId")
        public var trackingId: String
        @Named("revisionStatus")
        public var revisionStatus: Amazon.SellingPartner.Promotions.LatestRevision.RevisionStatus
        public var issues: [Amazon.SellingPartner.Promotions.PromotionIssue]?
        @Named("purchaseRequirements")
        public var purchaseRequirements: Amazon.SellingPartner.Promotions.PurchaseRequirements?
        public var budget: Amazon.SellingPartner.Promotions.Budget?
        @Named("customerSegments")
        public var customerSegments: [Amazon.SellingPartner.Promotions.CustomerSegment]?
        public var benefit: Amazon.SellingPartner.Promotions.PromotionBenefit?
        public var merchandising: Amazon.SellingPartner.Promotions.Merchandising?
        @Named("feeSnapshot")
        public var feeSnapshot: Amazon.SellingPartner.Promotions.PromotionFeeSnapshot?
        @Named("couponType")
        public var couponType: Amazon.SellingPartner.Promotions.LatestRevision.CouponType?

        @inline(never)
        public init(
            promotionTitle: String,
            selection: Amazon.SellingPartner.Promotions.Selection,
            schedule: Amazon.SellingPartner.Promotions.Schedule,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceId: String,
            promotionId: String,
            promotionType: Amazon.SellingPartner.Promotions.LatestRevision.PromotionType,
            trackingId: String,
            revisionStatus: Amazon.SellingPartner.Promotions.LatestRevision.RevisionStatus,
            issues: [Amazon.SellingPartner.Promotions.PromotionIssue]? = nil,
            purchaseRequirements: Amazon.SellingPartner.Promotions.PurchaseRequirements? = nil,
            budget: Amazon.SellingPartner.Promotions.Budget? = nil,
            customerSegments: [Amazon.SellingPartner.Promotions.CustomerSegment]? = nil,
            benefit: Amazon.SellingPartner.Promotions.PromotionBenefit? = nil,
            merchandising: Amazon.SellingPartner.Promotions.Merchandising? = nil,
            feeSnapshot: Amazon.SellingPartner.Promotions.PromotionFeeSnapshot? = nil,
            couponType: Amazon.SellingPartner.Promotions.LatestRevision.CouponType? = nil
        ) {
            self.promotionTitle = promotionTitle
            self.selection = selection
            self.schedule = schedule
            self.createdDate = createdDate
            self.lastUpdatedDate = lastUpdatedDate
            self.marketplaceId = marketplaceId
            self.promotionId = promotionId
            self.promotionType = promotionType
            self.trackingId = trackingId
            self.revisionStatus = revisionStatus
            self.issues = issues
            self.purchaseRequirements = purchaseRequirements
            self.budget = budget
            self.customerSegments = customerSegments
            self.benefit = benefit
            self.merchandising = merchandising
            self.feeSnapshot = feeSnapshot
            self.couponType = couponType
        }
    }
}

extension Amazon.SellingPartner.Promotions.LatestRevision.PromotionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASKET_BUILDING": .basketBuilding
            case "DEAL": .deal
            case "PRICE_DISCOUNT": .priceDiscount
            case "COUPON": .coupon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basketBuilding: "BASKET_BUILDING"
        case .deal: "DEAL"
        case .priceDiscount: "PRICE_DISCOUNT"
        case .coupon: "COUPON"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Promotions.LatestRevision.CouponType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "SUBSCRIBE_AND_SAVE": .subscribeAndSave
            case "REORDER_REWARDS": .reorderRewards
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .subscribeAndSave: "SUBSCRIBE_AND_SAVE"
        case .reorderRewards: "REORDER_REWARDS"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Promotions.LatestRevision.RevisionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROCESSING": .processing
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "PROCESSING"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Promotions.LatestRevision {
    public enum PromotionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basketBuilding
        case deal
        case priceDiscount
        case coupon
        case other(String)
    }
}

extension Amazon.SellingPartner.Promotions.LatestRevision {
    public enum CouponType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case subscribeAndSave
        case reorderRewards
        case other(String)
    }
}

extension Amazon.SellingPartner.Promotions.LatestRevision {
    public enum RevisionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case failed
        case other(String)
    }
}
