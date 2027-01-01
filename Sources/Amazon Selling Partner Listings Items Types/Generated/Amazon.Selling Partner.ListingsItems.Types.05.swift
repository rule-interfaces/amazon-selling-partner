public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSummaryByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("productType")
        public var productType: String
        public var status: [Amazon.`Selling Partner`.ListingsItems.ItemSummaryByMarketplace.Status]
        @Named("createdDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var asin: String?
        @Named("conditionType")
        public var conditionType: Amazon.`Selling Partner`.ListingsItems.ItemSummaryByMarketplace.ConditionType?
        @Named("fnSku")
        public var fnSku: String?
        @Named("itemName")
        public var itemName: String?
        @Named("mainImage")
        public var mainImage: Amazon.`Selling Partner`.ListingsItems.ItemImage?

        public init(
            marketplaceId: String,
            productType: String,
            status: [Amazon.`Selling Partner`.ListingsItems.ItemSummaryByMarketplace.Status],
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            asin: String? = nil,
            conditionType: Amazon.`Selling Partner`.ListingsItems.ItemSummaryByMarketplace.ConditionType? = nil,
            fnSku: String? = nil,
            itemName: String? = nil,
            mainImage: Amazon.`Selling Partner`.ListingsItems.ItemImage? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.productType = productType
            self.status = status
            self.createdDate = createdDate
            self.lastUpdatedDate = lastUpdatedDate
            self.asin = asin
            self.conditionType = conditionType
            self.fnSku = fnSku
            self.itemName = itemName
            self.mainImage = mainImage
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItems.ItemSummaryByMarketplace.ConditionType {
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

extension Amazon.`Selling Partner`.ListingsItems.ItemSummaryByMarketplace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUYABLE": .buyable
            case "DISCOVERABLE": .discoverable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyable: "BUYABLE"
        case .discoverable: "DISCOVERABLE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItems.ItemSummaryByMarketplace {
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

extension Amazon.`Selling Partner`.ListingsItems.ItemSummaryByMarketplace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyable
        case discoverable
        case other(String)
    }
}
