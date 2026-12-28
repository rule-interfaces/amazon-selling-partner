import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductTypeDefinitions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductTypeDefinition: Hashable, Sendable, JSON.Coded {
        public var schema: Amazon.SellingPartner.ProductTypeDefinitions.SchemaLink
        public var requirements: Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeDefinition.Requirements
        @Named("requirementsEnforced")
        public var requirementsEnforced: Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeDefinition.RequirementsEnforced
        @Named("propertyGroups")
        public var propertyGroups: [String: Amazon.SellingPartner.ProductTypeDefinitions.PropertyGroup]
        public var locale: String
        @Named("marketplaceIds")
        public var marketplaceIds: [String]
        @Named("productType")
        public var productType: String
        @Named("displayName")
        public var displayName: String
        @Named("productTypeVersion")
        public var productTypeVersion: Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeVersion
        @Named("metaSchema")
        public var metaSchema: Amazon.SellingPartner.ProductTypeDefinitions.SchemaLink?

        public init(
            schema: Amazon.SellingPartner.ProductTypeDefinitions.SchemaLink,
            requirements: Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeDefinition.Requirements,
            requirementsEnforced: Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeDefinition.RequirementsEnforced,
            propertyGroups: [String: Amazon.SellingPartner.ProductTypeDefinitions.PropertyGroup],
            locale: String,
            marketplaceIds: [String],
            productType: String,
            displayName: String,
            productTypeVersion: Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeVersion,
            metaSchema: Amazon.SellingPartner.ProductTypeDefinitions.SchemaLink? = nil
        ) {
            self.schema = schema
            self.requirements = requirements
            self.requirementsEnforced = requirementsEnforced
            self.propertyGroups = propertyGroups
            self.locale = locale
            self.marketplaceIds = marketplaceIds
            self.productType = productType
            self.displayName = displayName
            self.productTypeVersion = productTypeVersion
            self.metaSchema = metaSchema
        }
    }
}

extension Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeDefinition.Requirements {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LISTING": .listing
            case "LISTING_PRODUCT_ONLY": .listingProductOnly
            case "LISTING_OFFER_ONLY": .listingOfferOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .listing: "LISTING"
        case .listingProductOnly: "LISTING_PRODUCT_ONLY"
        case .listingOfferOnly: "LISTING_OFFER_ONLY"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeDefinition.RequirementsEnforced {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENFORCED": .enforced
            case "NOT_ENFORCED": .notEnforced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enforced: "ENFORCED"
        case .notEnforced: "NOT_ENFORCED"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeDefinition {
    public enum Requirements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listing
        case listingProductOnly
        case listingOfferOnly
        case other(String)
    }
}

extension Amazon.SellingPartner.ProductTypeDefinitions.ProductTypeDefinition {
    public enum RequirementsEnforced: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforced
        case notEnforced
        case other(String)
    }
}
