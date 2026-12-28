import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParkingWithAddressConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("parkingCostType")
        public var parkingCostType: Amazon.SellingPartner.SupplySources.ParkingWithAddressConfiguration.ParkingCostType?
        @Named("parkingSpotIdentificationType")
        public var parkingSpotIdentificationType: Amazon.SellingPartner.SupplySources.ParkingWithAddressConfiguration.ParkingSpotIdentificationType?
        @Named("numberOfParkingSpots")
        public var numberOfParkingSpots: Int64?
        public var address: Amazon.SellingPartner.SupplySources.Address?

        public init(
            parkingCostType: Amazon.SellingPartner.SupplySources.ParkingWithAddressConfiguration.ParkingCostType? = nil,
            parkingSpotIdentificationType: Amazon.SellingPartner.SupplySources.ParkingWithAddressConfiguration.ParkingSpotIdentificationType? = nil,
            numberOfParkingSpots: Int64? = nil,
            address: Amazon.SellingPartner.SupplySources.Address? = nil
        ) {
            self.parkingCostType = parkingCostType
            self.parkingSpotIdentificationType = parkingSpotIdentificationType
            self.numberOfParkingSpots = numberOfParkingSpots
            self.address = address
        }
    }
}

extension Amazon.SellingPartner.SupplySources.ParkingWithAddressConfiguration.ParkingCostType {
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

extension Amazon.SellingPartner.SupplySources.ParkingWithAddressConfiguration.ParkingSpotIdentificationType {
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

extension Amazon.SellingPartner.SupplySources.ParkingWithAddressConfiguration {
    public enum ParkingCostType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case other
        case otherValue(String)
    }
}

extension Amazon.SellingPartner.SupplySources.ParkingWithAddressConfiguration {
    public enum ParkingSpotIdentificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case numbered
        case other
        case otherValue(String)
    }
}
