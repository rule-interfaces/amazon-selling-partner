import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemRelationship: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.CatalogItems.ItemRelationship.TypeValue
        @Named("childAsins")
        public var childAsins: [String]?
        @Named("parentAsins")
        public var parentAsins: [String]?
        @Named("variationTheme")
        public var variationTheme: Amazon.`Selling Partner`.CatalogItems.ItemVariationTheme?

        public init(
            type: Amazon.`Selling Partner`.CatalogItems.ItemRelationship.TypeValue,
            childAsins: [String]? = nil,
            parentAsins: [String]? = nil,
            variationTheme: Amazon.`Selling Partner`.CatalogItems.ItemVariationTheme? = nil
        ) {
            self.type = type
            self.childAsins = childAsins
            self.parentAsins = parentAsins
            self.variationTheme = variationTheme
        }
    }
}

extension Amazon.`Selling Partner`.CatalogItems.ItemRelationship.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VARIATION": .variation
            case "PACKAGE_HIERARCHY": .packageHierarchy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .variation: "VARIATION"
        case .packageHierarchy: "PACKAGE_HIERARCHY"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.CatalogItems.ItemRelationship {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case variation
        case packageHierarchy
        case other(String)
    }
}
