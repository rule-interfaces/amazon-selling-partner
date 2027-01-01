import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubstitutionPreferences: Hashable, Sendable, JSON.Coded {
        @Named("SubstitutionType")
        public var substitutionType: Amazon.`Selling Partner`.OrdersV0.SubstitutionPreferences.SubstitutionType
        @Named("SubstitutionOptions")
        public var substitutionOptions: [Amazon.`Selling Partner`.OrdersV0.SubstitutionOption]?

        public init(substitutionType: Amazon.`Selling Partner`.OrdersV0.SubstitutionPreferences.SubstitutionType, substitutionOptions: [Amazon.`Selling Partner`.OrdersV0.SubstitutionOption]? = nil) {
            self.substitutionType = substitutionType
            self.substitutionOptions = substitutionOptions
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.SubstitutionPreferences.SubstitutionType {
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

extension Amazon.`Selling Partner`.OrdersV0.SubstitutionPreferences {
    public enum SubstitutionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerPreference
        case amazonRecommended
        case doNotSubstitute
        case other(String)
    }
}
