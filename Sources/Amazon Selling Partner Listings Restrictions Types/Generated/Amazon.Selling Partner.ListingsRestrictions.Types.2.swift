import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsRestrictions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restriction: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("conditionType")
        public var conditionType: Amazon.`Selling Partner`.ListingsRestrictions.Restriction.ConditionType?
        public var reasons: [Amazon.`Selling Partner`.ListingsRestrictions.Reason]?

        public init(
            marketplaceId: String,
            conditionType: Amazon.`Selling Partner`.ListingsRestrictions.Restriction.ConditionType? = nil,
            reasons: [Amazon.`Selling Partner`.ListingsRestrictions.Reason]? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.conditionType = conditionType
            self.reasons = reasons
        }
    }
}

extension Amazon.`Selling Partner`.ListingsRestrictions.Restriction.ConditionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new_new": .newNew
            case "new_open_box": .newOpenBox
            case "new_oem": .newOem
            case "refurbished_refurbished": .refurbishedRefurbished
            case "used_like_new": .usedLikeNew
            case "used_very_good": .usedVeryGood
            case "used_good": .usedGood
            case "used_acceptable": .usedAcceptable
            case "collectible_like_new": .collectibleLikeNew
            case "collectible_very_good": .collectibleVeryGood
            case "collectible_good": .collectibleGood
            case "collectible_acceptable": .collectibleAcceptable
            case "club_club": .clubClub
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .newNew: "new_new"
        case .newOpenBox: "new_open_box"
        case .newOem: "new_oem"
        case .refurbishedRefurbished: "refurbished_refurbished"
        case .usedLikeNew: "used_like_new"
        case .usedVeryGood: "used_very_good"
        case .usedGood: "used_good"
        case .usedAcceptable: "used_acceptable"
        case .collectibleLikeNew: "collectible_like_new"
        case .collectibleVeryGood: "collectible_very_good"
        case .collectibleGood: "collectible_good"
        case .collectibleAcceptable: "collectible_acceptable"
        case .clubClub: "club_club"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ListingsRestrictions.Restriction {
    public enum ConditionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case newNew
        case newOpenBox
        case newOem
        case refurbishedRefurbished
        case usedLikeNew
        case usedVeryGood
        case usedGood
        case usedAcceptable
        case collectibleLikeNew
        case collectibleVeryGood
        case collectibleGood
        case collectibleAcceptable
        case clubClub
        case other(String)
    }
}
