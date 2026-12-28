import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSubstitutionPreference: Hashable, Sendable, JSON.Coded {
        @Named("substitutionType")
        public var substitutionType: Amazon.SellingPartner.Orders.ItemSubstitutionPreference.SubstitutionType
        @Named("substitutionOptions")
        public var substitutionOptions: [Amazon.SellingPartner.Orders.ItemSubstitutionOption]?

        public init(substitutionType: Amazon.SellingPartner.Orders.ItemSubstitutionPreference.SubstitutionType, substitutionOptions: [Amazon.SellingPartner.Orders.ItemSubstitutionOption]? = nil) {
            self.substitutionType = substitutionType
            self.substitutionOptions = substitutionOptions
        }
    }
}

extension Amazon.SellingPartner.Orders.ItemSubstitutionPreference.SubstitutionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOMER_PREFERENCE": .customerPreference
            case "AMAZON_RECOMMENDED": .amazonRecommended
            case "DO_NOT_SUBSTITUTE": .doNotSubstitute
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerPreference: "CUSTOMER_PREFERENCE"
        case .amazonRecommended: "AMAZON_RECOMMENDED"
        case .doNotSubstitute: "DO_NOT_SUBSTITUTE"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Orders.ItemSubstitutionPreference {
    public enum SubstitutionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerPreference
        case amazonRecommended
        case doNotSubstitute
        case other(String)
    }
}
