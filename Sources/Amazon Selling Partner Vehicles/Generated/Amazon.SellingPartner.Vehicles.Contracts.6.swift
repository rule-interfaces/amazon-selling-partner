public import Amazon_Selling_Partner_Vehicles_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Vehicles.Path.Automotive {
    public struct Vehicles: Sendable {
        package let contract: AmazonSellingPartnerVehiclesContracts.API
    }
}

extension Amazon.SellingPartner.Vehicles.Path.Automotive {
    public var vehicles: Amazon.SellingPartner.Vehicles.Path.Automotive.Vehicles { .init(contract: contract) }
}

extension Amazon.SellingPartner.Vehicles.Path.Automotive.Vehicles {
    public func list(
        marketplaceId: String,
        vehicleType: AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Request.ListQuery.VehicleType,
        pageToken: String? = nil,
        updatedAfter: String? = nil
    ) async throws(Amazon.SellingPartner.Vehicles.Failure) -> Amazon.SellingPartner.Vehicles.VehiclesResponse {
        try await self.contract.automotive.vehicles.list(
            AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Request.ListQuery(marketplaceId: marketplaceId, vehicleType: vehicleType, pageToken: pageToken, updatedAfter: updatedAfter)
        ).body
    }

    public func listReply(
        marketplaceId: String,
        vehicleType: AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Request.ListQuery.VehicleType,
        pageToken: String? = nil,
        updatedAfter: String? = nil
    ) async throws(Amazon.SellingPartner.Vehicles.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Reply.ListHeaders, Amazon.SellingPartner.Vehicles.VehiclesResponse>
    {
        try await self.contract.automotive.vehicles.list(
            AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.Request.ListQuery(marketplaceId: marketplaceId, vehicleType: vehicleType, pageToken: pageToken, updatedAfter: updatedAfter)
        )
    }
}
