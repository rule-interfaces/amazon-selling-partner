import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageVolume: Hashable, Sendable, JSON.Coded {
        @Named("unitOfMeasurement")
        public var unitOfMeasurement: Amazon.`Selling Partner`.WarehousingAndDistribution.PackageVolume.UnitOfMeasurement
        public var volume: Double

        public init(unitOfMeasurement: Amazon.`Selling Partner`.WarehousingAndDistribution.PackageVolume.UnitOfMeasurement, volume: Double) {
            self.unitOfMeasurement = unitOfMeasurement
            self.volume = volume
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.PackageVolume.UnitOfMeasurement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CU_IN": .cuIn
            case "CBM": .cbm
            case "CC": .cc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cuIn: "CU_IN"
        case .cbm: "CBM"
        case .cc: "CC"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.PackageVolume {
    public enum UnitOfMeasurement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cuIn
        case cbm
        case cc
        case other(String)
    }
}
