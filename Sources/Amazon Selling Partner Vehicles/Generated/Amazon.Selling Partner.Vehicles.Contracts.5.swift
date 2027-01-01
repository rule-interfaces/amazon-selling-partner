public import Amazon_Selling_Partner_Vehicles_Types

extension Amazon.`Selling Partner`.Vehicles.Path {
    public struct Automotive: Sendable {
        package let contract: AmazonSellingPartnerVehiclesContracts.API
    }
}

extension Amazon.`Selling Partner`.Vehicles.Path {
    public var automotive: Amazon.`Selling Partner`.Vehicles.Path.Automotive { .init(contract: contract) }
}
