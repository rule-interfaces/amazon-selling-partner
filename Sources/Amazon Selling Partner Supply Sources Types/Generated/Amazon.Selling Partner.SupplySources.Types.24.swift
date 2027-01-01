import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParkingConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("parkingCostType")
        public var parkingCostType: Amazon.`Selling Partner`.SupplySources.ParkingConfiguration.ParkingCostType?
        @Named("parkingSpotIdentificationType")
        public var parkingSpotIdentificationType: Amazon.`Selling Partner`.SupplySources.ParkingConfiguration.ParkingSpotIdentificationType?
        @Named("numberOfParkingSpots")
        public var numberOfParkingSpots: Int64?

        public init(
            parkingCostType: Amazon.`Selling Partner`.SupplySources.ParkingConfiguration.ParkingCostType? = nil,
            parkingSpotIdentificationType: Amazon.`Selling Partner`.SupplySources.ParkingConfiguration.ParkingSpotIdentificationType? = nil,
            numberOfParkingSpots: Int64? = nil
        ) {
            self.parkingCostType = parkingCostType
            self.parkingSpotIdentificationType = parkingSpotIdentificationType
            self.numberOfParkingSpots = numberOfParkingSpots
        }
    }
}

extension Amazon.`Selling Partner`.SupplySources.ParkingConfiguration.ParkingCostType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Free": .free
            case "Other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .free: "Free"
        case .other: "Other"
        case .otherValue(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.SupplySources.ParkingConfiguration.ParkingSpotIdentificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Numbered": .numbered
            case "Other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .numbered: "Numbered"
        case .other: "Other"
        case .otherValue(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.SupplySources.ParkingConfiguration {
    public enum ParkingCostType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case other
        case otherValue(String)
    }
}

extension Amazon.`Selling Partner`.SupplySources.ParkingConfiguration {
    public enum ParkingSpotIdentificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case numbered
        case other
        case otherValue(String)
    }
}
