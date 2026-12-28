import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Participant: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var role: Amazon.SellingPartner.Support.Participant.Role

        public init(displayName: String, role: Amazon.SellingPartner.Support.Participant.Role) {
            self.displayName = displayName
            self.role = role
        }
    }
}

extension Amazon.SellingPartner.Support.Participant.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON": .amazon
            case "SELLING_PARTNER": .sellingPartner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazon: "AMAZON"
        case .sellingPartner: "SELLING_PARTNER"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Support.Participant {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case sellingPartner
        case other(String)
    }
}
