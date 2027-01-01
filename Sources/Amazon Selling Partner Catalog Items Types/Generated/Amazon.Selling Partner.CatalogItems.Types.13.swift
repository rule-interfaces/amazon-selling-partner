import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemVendorDetailsByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("brandCode")
        public var brandCode: String?
        @Named("manufacturerCode")
        public var manufacturerCode: String?
        @Named("manufacturerCodeParent")
        public var manufacturerCodeParent: String?
        @Named("productCategory")
        public var productCategory: Amazon.`Selling Partner`.CatalogItems.ItemVendorDetailsCategory?
        @Named("productGroup")
        public var productGroup: String?
        @Named("productSubcategory")
        public var productSubcategory: Amazon.`Selling Partner`.CatalogItems.ItemVendorDetailsCategory?
        @Named("replenishmentCategory")
        public var replenishmentCategory: Amazon.`Selling Partner`.CatalogItems.ItemVendorDetailsByMarketplace.ReplenishmentCategory?

        public init(
            marketplaceId: String,
            brandCode: String? = nil,
            manufacturerCode: String? = nil,
            manufacturerCodeParent: String? = nil,
            productCategory: Amazon.`Selling Partner`.CatalogItems.ItemVendorDetailsCategory? = nil,
            productGroup: String? = nil,
            productSubcategory: Amazon.`Selling Partner`.CatalogItems.ItemVendorDetailsCategory? = nil,
            replenishmentCategory: Amazon.`Selling Partner`.CatalogItems.ItemVendorDetailsByMarketplace.ReplenishmentCategory? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.brandCode = brandCode
            self.manufacturerCode = manufacturerCode
            self.manufacturerCodeParent = manufacturerCodeParent
            self.productCategory = productCategory
            self.productGroup = productGroup
            self.productSubcategory = productSubcategory
            self.replenishmentCategory = replenishmentCategory
        }
    }
}

extension Amazon.`Selling Partner`.CatalogItems.ItemVendorDetailsByMarketplace.ReplenishmentCategory {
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

extension Amazon.`Selling Partner`.CatalogItems.ItemVendorDetailsByMarketplace {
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
