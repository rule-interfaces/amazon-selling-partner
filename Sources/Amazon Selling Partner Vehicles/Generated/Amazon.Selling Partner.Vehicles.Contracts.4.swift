public import Amazon_Selling_Partner_Vehicles_Types

extension Amazon.`Selling Partner`.Vehicles {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerVehiclesContracts.API

        public init(_ api: AmazonSellingPartnerVehiclesContracts.API) { contract = api }
    }
}
