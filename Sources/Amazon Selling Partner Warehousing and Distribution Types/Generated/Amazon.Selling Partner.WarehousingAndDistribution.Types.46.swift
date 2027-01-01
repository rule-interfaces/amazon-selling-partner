import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageWeight: Hashable, Sendable, JSON.Coded {
        @Named("unitOfMeasurement")
        public var unitOfMeasurement: Amazon.`Selling Partner`.WarehousingAndDistribution.PackageWeight.UnitOfMeasurement
        public var weight: Double

        public init(unitOfMeasurement: Amazon.`Selling Partner`.WarehousingAndDistribution.PackageWeight.UnitOfMeasurement, weight: Double) {
            self.unitOfMeasurement = unitOfMeasurement
            self.weight = weight
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.PackageWeight.UnitOfMeasurement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POUNDS": .pounds
            case "KILOGRAMS": .kilograms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pounds: "POUNDS"
        case .kilograms: "KILOGRAMS"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.PackageWeight {
    public enum UnitOfMeasurement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pounds
        case kilograms
        case other(String)
    }
}
