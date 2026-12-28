public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplenishmentPreferences: Hashable, Sendable, JSON.Coded {
        public var confirmation: Amazon.SellingPartner.WarehousingAndDistribution.ReplenishmentPreferences.Confirmation?

        public init(confirmation: Amazon.SellingPartner.WarehousingAndDistribution.ReplenishmentPreferences.Confirmation? = nil) {
            self.confirmation = confirmation
        }
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.ReplenishmentPreferences.Confirmation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.ReplenishmentPreferences {
    public enum Confirmation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}
