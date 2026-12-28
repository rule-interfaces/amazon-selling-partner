import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferProgramConfiguration: Hashable, Sendable, JSON.Coded {
        public var preferences: Amazon.SellingPartner.Replenishment.OfferProgramConfigurationPreferences?
        public var promotions: Amazon.SellingPartner.Replenishment.OfferProgramConfigurationPromotions?
        @Named("enrollmentMethod")
        public var enrollmentMethod: Amazon.SellingPartner.Replenishment.OfferProgramConfiguration.EnrollmentMethod?

        public init(
            preferences: Amazon.SellingPartner.Replenishment.OfferProgramConfigurationPreferences? = nil,
            promotions: Amazon.SellingPartner.Replenishment.OfferProgramConfigurationPromotions? = nil,
            enrollmentMethod: Amazon.SellingPartner.Replenishment.OfferProgramConfiguration.EnrollmentMethod? = nil
        ) {
            self.preferences = preferences
            self.promotions = promotions
            self.enrollmentMethod = enrollmentMethod
        }
    }
}

extension Amazon.SellingPartner.Replenishment.OfferProgramConfiguration.EnrollmentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANUAL": .manual
            case "AUTOMATIC": .automatic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "MANUAL"
        case .automatic: "AUTOMATIC"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Replenishment.OfferProgramConfiguration {
    public enum EnrollmentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case automatic
        case other(String)
    }
}
