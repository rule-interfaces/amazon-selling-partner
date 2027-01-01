public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplenishmentPreferences: Hashable, Sendable, JSON.Coded {
        public var confirmation: Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentPreferences.Confirmation?

        public init(confirmation: Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentPreferences.Confirmation? = nil) {
            self.confirmation = confirmation
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentPreferences.Confirmation {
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

extension Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentPreferences {
    public enum Confirmation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}
