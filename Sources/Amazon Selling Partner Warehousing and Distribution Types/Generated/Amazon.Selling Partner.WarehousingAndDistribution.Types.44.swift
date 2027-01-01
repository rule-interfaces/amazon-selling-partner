import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageDimensions: Hashable, Sendable, JSON.Coded {
        public var height: Double
        public var length: Double
        @Named("unitOfMeasurement")
        public var unitOfMeasurement: Amazon.`Selling Partner`.WarehousingAndDistribution.PackageDimensions.UnitOfMeasurement
        public var width: Double

        public init(height: Double, length: Double, unitOfMeasurement: Amazon.`Selling Partner`.WarehousingAndDistribution.PackageDimensions.UnitOfMeasurement, width: Double) {
            self.height = height
            self.length = length
            self.unitOfMeasurement = unitOfMeasurement
            self.width = width
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.PackageDimensions.UnitOfMeasurement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCHES": .inches
            case "CENTIMETERS": .centimeters
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inches: "INCHES"
        case .centimeters: "CENTIMETERS"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.PackageDimensions {
    public enum UnitOfMeasurement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inches
        case centimeters
        case other(String)
    }
}
