public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Vehicles {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VehiclesResponse: Hashable, Sendable, JSON.Coded {
        public var vehicles: [Amazon.SellingPartner.Vehicles.Vehicle]
        public var pagination: Amazon.SellingPartner.Vehicles.Pagination?

        public init(vehicles: [Amazon.SellingPartner.Vehicles.Vehicle], pagination: Amazon.SellingPartner.Vehicles.Pagination? = nil) {
            self.vehicles = vehicles
            self.pagination = pagination
        }
    }
}
