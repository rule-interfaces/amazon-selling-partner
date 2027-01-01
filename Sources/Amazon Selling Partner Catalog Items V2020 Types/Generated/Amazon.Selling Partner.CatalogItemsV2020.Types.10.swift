import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemVariationsByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var asins: [String]
        @Named("variationType")
        public var variationType: Amazon.`Selling Partner`.CatalogItemsV2020.ItemVariationsByMarketplace.VariationType

        public init(marketplaceId: String, asins: [String], variationType: Amazon.`Selling Partner`.CatalogItemsV2020.ItemVariationsByMarketplace.VariationType) {
            self.marketplaceId = marketplaceId
            self.asins = asins
            self.variationType = variationType
        }
    }
}

extension Amazon.`Selling Partner`.CatalogItemsV2020.ItemVariationsByMarketplace.VariationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PARENT": .parent
            case "CHILD": .child
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .parent: "PARENT"
        case .child: "CHILD"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.CatalogItemsV2020.ItemVariationsByMarketplace {
    public enum VariationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case parent
        case child
        case other(String)
    }
}
