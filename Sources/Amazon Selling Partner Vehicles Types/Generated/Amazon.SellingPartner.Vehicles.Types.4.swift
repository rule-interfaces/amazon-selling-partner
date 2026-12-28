public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Vehicles {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EngineOutput: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var unit: Amazon.SellingPartner.Vehicles.EngineOutput.Unit

        public init(value: Double, unit: Amazon.SellingPartner.Vehicles.EngineOutput.Unit) {
            self.value = value
            self.unit = unit
        }
    }
}

extension Amazon.SellingPartner.Vehicles.EngineOutput.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KILOWATT": .kilowatt
            case "HORSEPOWER": .horsepower
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kilowatt: "KILOWATT"
        case .horsepower: "HORSEPOWER"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Vehicles.EngineOutput {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kilowatt
        case horsepower
        case other(String)
    }
}
