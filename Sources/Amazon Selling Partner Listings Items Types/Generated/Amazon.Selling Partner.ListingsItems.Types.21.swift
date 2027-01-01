import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemRelationship: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.ListingsItems.ItemRelationship.TypeValue
        @Named("childSkus")
        public var childSkus: [String]?
        @Named("parentSkus")
        public var parentSkus: [String]?
        @Named("variationTheme")
        public var variationTheme: Amazon.`Selling Partner`.ListingsItems.ItemVariationTheme?

        public init(
            type: Amazon.`Selling Partner`.ListingsItems.ItemRelationship.TypeValue,
            childSkus: [String]? = nil,
            parentSkus: [String]? = nil,
            variationTheme: Amazon.`Selling Partner`.ListingsItems.ItemVariationTheme? = nil
        ) {
            self.type = type
            self.childSkus = childSkus
            self.parentSkus = parentSkus
            self.variationTheme = variationTheme
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItems.ItemRelationship.TypeValue {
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

extension Amazon.`Selling Partner`.ListingsItems.ItemRelationship {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case variation
        case packageHierarchy
        case other(String)
    }
}
