public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Vehicles {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VehiclesResponse: Hashable, Sendable, JSON.Coded {
        public var vehicles: [Amazon.`Selling Partner`.Vehicles.Vehicle]
        public var pagination: Amazon.`Selling Partner`.Vehicles.Pagination?

        public init(vehicles: [Amazon.`Selling Partner`.Vehicles.Vehicle], pagination: Amazon.`Selling Partner`.Vehicles.Pagination? = nil) {
            self.vehicles = vehicles
            self.pagination = pagination
        }
    }
}
