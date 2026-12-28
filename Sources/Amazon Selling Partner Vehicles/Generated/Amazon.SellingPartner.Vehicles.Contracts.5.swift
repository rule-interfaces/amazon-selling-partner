public import Amazon_Selling_Partner_Vehicles_Types

extension Amazon.SellingPartner.Vehicles.Path {
    public struct Automotive: Sendable {
        package let contract: AmazonSellingPartnerVehiclesContracts.API
    }
}

extension Amazon.SellingPartner.Vehicles.Path {
    public var automotive: Amazon.SellingPartner.Vehicles.Path.Automotive { .init(contract: contract) }
}
