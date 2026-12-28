public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPromotionResponse: Hashable, Sendable, JSON.Coded {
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
        public var promotionType: Amazon.SellingPartner.Promotions.GetPromotionResponse.PromotionType
        @Named("trackingId")
        public var trackingId: String
        public var status: Amazon.SellingPartner.Promotions.GetPromotionResponse.Status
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
        public var couponType: Amazon.SellingPartner.Promotions.GetPromotionResponse.CouponType?
        @Named("latestRevision")
        public var latestRevision: Amazon.SellingPartner.Promotions.LatestRevision?

        @inline(never)
        public init(
            promotionTitle: String,
            selection: Amazon.SellingPartner.Promotions.Selection,
            schedule: Amazon.SellingPartner.Promotions.Schedule,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceId: String,
            promotionId: String,
            promotionType: Amazon.SellingPartner.Promotions.GetPromotionResponse.PromotionType,
            trackingId: String,
            status: Amazon.SellingPartner.Promotions.GetPromotionResponse.Status,
            issues: [Amazon.SellingPartner.Promotions.PromotionIssue]? = nil,
            purchaseRequirements: Amazon.SellingPartner.Promotions.PurchaseRequirements? = nil,
            budget: Amazon.SellingPartner.Promotions.Budget? = nil,
            customerSegments: [Amazon.SellingPartner.Promotions.CustomerSegment]? = nil,
            benefit: Amazon.SellingPartner.Promotions.PromotionBenefit? = nil,
            merchandising: Amazon.SellingPartner.Promotions.Merchandising? = nil,
            feeSnapshot: Amazon.SellingPartner.Promotions.PromotionFeeSnapshot? = nil,
            couponType: Amazon.SellingPartner.Promotions.GetPromotionResponse.CouponType? = nil,
            latestRevision: Amazon.SellingPartner.Promotions.LatestRevision? = nil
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
            self.status = status
            self.issues = issues
            self.purchaseRequirements = purchaseRequirements
            self.budget = budget
            self.customerSegments = customerSegments
            self.benefit = benefit
            self.merchandising = merchandising
            self.feeSnapshot = feeSnapshot
            self.couponType = couponType
            self.latestRevision = latestRevision
        }
    }
}

extension Amazon.SellingPartner.Promotions.GetPromotionResponse.PromotionType {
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

extension Amazon.SellingPartner.Promotions.GetPromotionResponse.CouponType {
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

extension Amazon.SellingPartner.Promotions.GetPromotionResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROCESSING": .processing
            case "UPCOMING": .upcoming
            case "RUNNING": .running
            case "EXPIRED": .expired
            case "FAILED": .failed
            case "CANCELLING": .cancelling
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "PROCESSING"
        case .upcoming: "UPCOMING"
        case .running: "RUNNING"
        case .expired: "EXPIRED"
        case .failed: "FAILED"
        case .cancelling: "CANCELLING"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Promotions.GetPromotionResponse {
    public enum PromotionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basketBuilding
        case deal
        case priceDiscount
        case coupon
        case other(String)
    }
}

extension Amazon.SellingPartner.Promotions.GetPromotionResponse {
    public enum CouponType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case subscribeAndSave
        case reorderRewards
        case other(String)
    }
}

extension Amazon.SellingPartner.Promotions.GetPromotionResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case upcoming
        case running
        case expired
        case failed
        case cancelling
        case cancelled
        case other(String)
    }
}
