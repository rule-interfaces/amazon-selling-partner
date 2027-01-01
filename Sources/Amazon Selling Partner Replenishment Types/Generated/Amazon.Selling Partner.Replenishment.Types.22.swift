import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferProgramConfigurationPreferences: Hashable, Sendable, JSON.Coded {
        @Named("autoEnrollment")
        public var autoEnrollment: Amazon.`Selling Partner`.Replenishment.OfferProgramConfigurationPreferences.AutoEnrollment?

        public init(autoEnrollment: Amazon.`Selling Partner`.Replenishment.OfferProgramConfigurationPreferences.AutoEnrollment? = nil) {
            self.autoEnrollment = autoEnrollment
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.OfferProgramConfigurationPreferences.AutoEnrollment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPTED_IN": .optedIn
            case "OPTED_OUT": .optedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optedIn: "OPTED_IN"
        case .optedOut: "OPTED_OUT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.OfferProgramConfigurationPreferences {
    public enum AutoEnrollment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optedIn
        case optedOut
        case other(String)
    }
}
