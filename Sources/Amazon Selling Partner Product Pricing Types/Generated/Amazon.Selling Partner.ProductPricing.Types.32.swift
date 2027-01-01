public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimeDetails: Hashable, Sendable, JSON.Coded {
        public var eligibility: Amazon.`Selling Partner`.ProductPricing.PrimeDetails.Eligibility

        public init(eligibility: Amazon.`Selling Partner`.ProductPricing.PrimeDetails.Eligibility) {
            self.eligibility = eligibility
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricing.PrimeDetails.Eligibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NATIONAL": .national
            case "REGIONAL": .regional
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .national: "NATIONAL"
        case .regional: "REGIONAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricing.PrimeDetails {
    public enum Eligibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case national
        case regional
        case none
        case other(String)
    }
}
