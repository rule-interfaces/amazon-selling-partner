import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Vehicles {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vehicle: Hashable, Sendable, JSON.Coded {
        public var make: String
        public var model: String
        public var identifiers: [Amazon.`Selling Partner`.Vehicles.VehicleIdentifiers]
        @Named("variantName")
        public var variantName: String?
        @Named("bodyStyle")
        public var bodyStyle: String?
        @Named("driveType")
        public var driveType: String?
        public var energy: String?
        @Named("engineOutput")
        public var engineOutput: [Amazon.`Selling Partner`.Vehicles.EngineOutput]?
        @Named("manufacturingStartDate")
        public var manufacturingStartDate: Amazon.`Selling Partner`.Vehicles.MonthAndYear?
        @Named("manufacturingStopDate")
        public var manufacturingStopDate: Amazon.`Selling Partner`.Vehicles.MonthAndYear?
        @Named("lastProcessedDate")
        public var lastProcessedDate: String?
        public var status: Amazon.`Selling Partner`.Vehicles.Vehicle.Status?

        public init(
            make: String,
            model: String,
            identifiers: [Amazon.`Selling Partner`.Vehicles.VehicleIdentifiers],
            variantName: String? = nil,
            bodyStyle: String? = nil,
            driveType: String? = nil,
            energy: String? = nil,
            engineOutput: [Amazon.`Selling Partner`.Vehicles.EngineOutput]? = nil,
            manufacturingStartDate: Amazon.`Selling Partner`.Vehicles.MonthAndYear? = nil,
            manufacturingStopDate: Amazon.`Selling Partner`.Vehicles.MonthAndYear? = nil,
            lastProcessedDate: String? = nil,
            status: Amazon.`Selling Partner`.Vehicles.Vehicle.Status? = nil
        ) {
            self.make = make
            self.model = model
            self.identifiers = identifiers
            self.variantName = variantName
            self.bodyStyle = bodyStyle
            self.driveType = driveType
            self.energy = energy
            self.engineOutput = engineOutput
            self.manufacturingStartDate = manufacturingStartDate
            self.manufacturingStopDate = manufacturingStopDate
            self.lastProcessedDate = lastProcessedDate
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.Vehicles.Vehicle.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Vehicles.Vehicle {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleted
        case other(String)
    }
}
