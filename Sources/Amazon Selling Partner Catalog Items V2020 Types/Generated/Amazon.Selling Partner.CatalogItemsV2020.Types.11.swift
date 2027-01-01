import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemVendorDetailsByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("brandCode")
        public var brandCode: String?
        @Named("categoryCode")
        public var categoryCode: String?
        @Named("manufacturerCode")
        public var manufacturerCode: String?
        @Named("manufacturerCodeParent")
        public var manufacturerCodeParent: String?
        @Named("productGroup")
        public var productGroup: String?
        @Named("replenishmentCategory")
        public var replenishmentCategory: Amazon.`Selling Partner`.CatalogItemsV2020.ItemVendorDetailsByMarketplace.ReplenishmentCategory?
        @Named("subcategoryCode")
        public var subcategoryCode: String?

        public init(
            marketplaceId: String,
            brandCode: String? = nil,
            categoryCode: String? = nil,
            manufacturerCode: String? = nil,
            manufacturerCodeParent: String? = nil,
            productGroup: String? = nil,
            replenishmentCategory: Amazon.`Selling Partner`.CatalogItemsV2020.ItemVendorDetailsByMarketplace.ReplenishmentCategory? = nil,
            subcategoryCode: String? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.brandCode = brandCode
            self.categoryCode = categoryCode
            self.manufacturerCode = manufacturerCode
            self.manufacturerCodeParent = manufacturerCodeParent
            self.productGroup = productGroup
            self.replenishmentCategory = replenishmentCategory
            self.subcategoryCode = subcategoryCode
        }
    }
}

extension Amazon.`Selling Partner`.CatalogItemsV2020.ItemVendorDetailsByMarketplace.ReplenishmentCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOCATED": .allocated
            case "BASIC_REPLENISHMENT": .basicReplenishment
            case "IN_SEASON": .inSeason
            case "LIMITED_REPLENISHMENT": .limitedReplenishment
            case "MANUFACTURER_OUT_OF_STOCK": .manufacturerOutOfStock
            case "NEW_PRODUCT": .newProduct
            case "NON_REPLENISHABLE": .nonReplenishable
            case "NON_STOCKUPABLE": .nonStockupable
            case "OBSOLETE": .obsolete
            case "PLANNED_REPLENISHMENT": .plannedReplenishment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allocated: "ALLOCATED"
        case .basicReplenishment: "BASIC_REPLENISHMENT"
        case .inSeason: "IN_SEASON"
        case .limitedReplenishment: "LIMITED_REPLENISHMENT"
        case .manufacturerOutOfStock: "MANUFACTURER_OUT_OF_STOCK"
        case .newProduct: "NEW_PRODUCT"
        case .nonReplenishable: "NON_REPLENISHABLE"
        case .nonStockupable: "NON_STOCKUPABLE"
        case .obsolete: "OBSOLETE"
        case .plannedReplenishment: "PLANNED_REPLENISHMENT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.CatalogItemsV2020.ItemVendorDetailsByMarketplace {
    public enum ReplenishmentCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allocated
        case basicReplenishment
        case inSeason
        case limitedReplenishment
        case manufacturerOutOfStock
        case newProduct
        case nonReplenishable
        case nonStockupable
        case obsolete
        case plannedReplenishment
        case other(String)
    }
}
