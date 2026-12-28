import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemRelationship: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.SellingPartner.ListingsItems.ItemRelationship.TypeValue
        @Named("childSkus")
        public var childSkus: [String]?
        @Named("parentSkus")
        public var parentSkus: [String]?
        @Named("variationTheme")
        public var variationTheme: Amazon.SellingPartner.ListingsItems.ItemVariationTheme?

        public init(
            type: Amazon.SellingPartner.ListingsItems.ItemRelationship.TypeValue,
            childSkus: [String]? = nil,
            parentSkus: [String]? = nil,
            variationTheme: Amazon.SellingPartner.ListingsItems.ItemVariationTheme? = nil
        ) {
            self.type = type
            self.childSkus = childSkus
            self.parentSkus = parentSkus
            self.variationTheme = variationTheme
        }
    }
}

extension Amazon.SellingPartner.ListingsItems.ItemRelationship.TypeValue {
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

extension Amazon.SellingPartner.ListingsItems.ItemRelationship {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case variation
        case packageHierarchy
        case other(String)
    }
}
