import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkuEligibility: Hashable, Sendable, JSON.Coded {
        @Named("packageQuantity")
        public var packageQuantity: Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity
        public var status: Amazon.`Selling Partner`.WarehousingAndDistribution.SkuEligibility.Status
        @Named("ineligibilityReasons")
        public var ineligibilityReasons: [Amazon.`Selling Partner`.WarehousingAndDistribution.SkuIneligibilityReason]?

        public init(
            packageQuantity: Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity,
            status: Amazon.`Selling Partner`.WarehousingAndDistribution.SkuEligibility.Status,
            ineligibilityReasons: [Amazon.`Selling Partner`.WarehousingAndDistribution.SkuIneligibilityReason]? = nil
        ) {
            self.packageQuantity = packageQuantity
            self.status = status
            self.ineligibilityReasons = ineligibilityReasons
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.SkuEligibility.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ELIGIBLE": .eligible
            case "INELIGIBLE": .ineligible
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eligible: "ELIGIBLE"
        case .ineligible: "INELIGIBLE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.SkuEligibility {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eligible
        case ineligible
        case other(String)
    }
}
