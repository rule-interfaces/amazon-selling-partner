public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPromotionResponse: Hashable, Sendable, JSON.Coded {
        @Named("promotionTitle")
        public var promotionTitle: String
        public var selection: Amazon.`Selling Partner`.Promotions.Selection
        public var schedule: Amazon.`Selling Partner`.Promotions.Schedule
        @Named("createdDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("promotionId")
        public var promotionId: String
        @Named("promotionType")
        public var promotionType: Amazon.`Selling Partner`.Promotions.GetPromotionResponse.PromotionType
        @Named("trackingId")
        public var trackingId: String
        public var status: Amazon.`Selling Partner`.Promotions.GetPromotionResponse.Status
        public var issues: [Amazon.`Selling Partner`.Promotions.PromotionIssue]?
        @Named("purchaseRequirements")
        public var purchaseRequirements: Amazon.`Selling Partner`.Promotions.PurchaseRequirements?
        public var budget: Amazon.`Selling Partner`.Promotions.Budget?
        @Named("customerSegments")
        public var customerSegments: [Amazon.`Selling Partner`.Promotions.CustomerSegment]?
        public var benefit: Amazon.`Selling Partner`.Promotions.PromotionBenefit?
        public var merchandising: Amazon.`Selling Partner`.Promotions.Merchandising?
        @Named("feeSnapshot")
        public var feeSnapshot: Amazon.`Selling Partner`.Promotions.PromotionFeeSnapshot?
        @Named("couponType")
        public var couponType: Amazon.`Selling Partner`.Promotions.GetPromotionResponse.CouponType?
        @Named("latestRevision")
        public var latestRevision: Amazon.`Selling Partner`.Promotions.LatestRevision?

        @inline(never)
        public init(
            promotionTitle: String,
            selection: Amazon.`Selling Partner`.Promotions.Selection,
            schedule: Amazon.`Selling Partner`.Promotions.Schedule,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceId: String,
            promotionId: String,
            promotionType: Amazon.`Selling Partner`.Promotions.GetPromotionResponse.PromotionType,
            trackingId: String,
            status: Amazon.`Selling Partner`.Promotions.GetPromotionResponse.Status,
            issues: [Amazon.`Selling Partner`.Promotions.PromotionIssue]? = nil,
            purchaseRequirements: Amazon.`Selling Partner`.Promotions.PurchaseRequirements? = nil,
            budget: Amazon.`Selling Partner`.Promotions.Budget? = nil,
            customerSegments: [Amazon.`Selling Partner`.Promotions.CustomerSegment]? = nil,
            benefit: Amazon.`Selling Partner`.Promotions.PromotionBenefit? = nil,
            merchandising: Amazon.`Selling Partner`.Promotions.Merchandising? = nil,
            feeSnapshot: Amazon.`Selling Partner`.Promotions.PromotionFeeSnapshot? = nil,
            couponType: Amazon.`Selling Partner`.Promotions.GetPromotionResponse.CouponType? = nil,
            latestRevision: Amazon.`Selling Partner`.Promotions.LatestRevision? = nil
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

extension Amazon.`Selling Partner`.Promotions.GetPromotionResponse.PromotionType {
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

extension Amazon.`Selling Partner`.Promotions.GetPromotionResponse.CouponType {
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

extension Amazon.`Selling Partner`.Promotions.GetPromotionResponse.Status {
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

extension Amazon.`Selling Partner`.Promotions.GetPromotionResponse {
    public enum PromotionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basketBuilding
        case deal
        case priceDiscount
        case coupon
        case other(String)
    }
}

extension Amazon.`Selling Partner`.Promotions.GetPromotionResponse {
    public enum CouponType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case subscribeAndSave
        case reorderRewards
        case other(String)
    }
}

extension Amazon.`Selling Partner`.Promotions.GetPromotionResponse {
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
