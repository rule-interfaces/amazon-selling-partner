import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Measurement: Hashable, Sendable, JSON.Coded {
        @Named("Unit")
        public var unit: Amazon.`Selling Partner`.OrdersV0.Measurement.Unit
        @Named("Value")
        public var value: Double

        public init(unit: Amazon.`Selling Partner`.OrdersV0.Measurement.Unit, value: Double) {
            self.unit = unit
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Measurement.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OUNCES": .ounces
            case "POUNDS": .pounds
            case "KILOGRAMS": .kilograms
            case "GRAMS": .grams
            case "MILLIGRAMS": .milligrams
            case "INCHES": .inches
            case "FEET": .feet
            case "METERS": .meters
            case "CENTIMETERS": .centimeters
            case "MILLIMETERS": .millimeters
            case "SQUARE_METERS": .squareMeters
            case "SQUARE_CENTIMETERS": .squareCentimeters
            case "SQUARE_FEET": .squareFeet
            case "SQUARE_INCHES": .squareInches
            case "GALLONS": .gallons
            case "PINTS": .pints
            case "QUARTS": .quarts
            case "FLUID_OUNCES": .fluidOunces
            case "LITERS": .liters
            case "CUBIC_METERS": .cubicMeters
            case "CUBIC_FEET": .cubicFeet
            case "CUBIC_INCHES": .cubicInches
            case "CUBIC_CENTIMETERS": .cubicCentimeters
            case "COUNT": .count
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ounces: "OUNCES"
        case .pounds: "POUNDS"
        case .kilograms: "KILOGRAMS"
        case .grams: "GRAMS"
        case .milligrams: "MILLIGRAMS"
        case .inches: "INCHES"
        case .feet: "FEET"
        case .meters: "METERS"
        case .centimeters: "CENTIMETERS"
        case .millimeters: "MILLIMETERS"
        case .squareMeters: "SQUARE_METERS"
        case .squareCentimeters: "SQUARE_CENTIMETERS"
        case .squareFeet: "SQUARE_FEET"
        case .squareInches: "SQUARE_INCHES"
        case .gallons: "GALLONS"
        case .pints: "PINTS"
        case .quarts: "QUARTS"
        case .fluidOunces: "FLUID_OUNCES"
        case .liters: "LITERS"
        case .cubicMeters: "CUBIC_METERS"
        case .cubicFeet: "CUBIC_FEET"
        case .cubicInches: "CUBIC_INCHES"
        case .cubicCentimeters: "CUBIC_CENTIMETERS"
        case .count: "COUNT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Measurement {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ounces
        case pounds
        case kilograms
        case grams
        case milligrams
        case inches
        case feet
        case meters
        case centimeters
        case millimeters
        case squareMeters
        case squareCentimeters
        case squareFeet
        case squareInches
        case gallons
        case pints
        case quarts
        case fluidOunces
        case liters
        case cubicMeters
        case cubicFeet
        case cubicInches
        case cubicCentimeters
        case count
        case other(String)
    }
}
