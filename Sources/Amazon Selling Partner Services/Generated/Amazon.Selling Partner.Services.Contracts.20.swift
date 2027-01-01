public import Amazon_Selling_Partner_Services_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path {
    public struct Reservation: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
    }
}

extension Amazon.`Selling Partner`.Services.Path {
    public var reservation: Amazon.`Selling Partner`.Services.Path.Reservation { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Services.Path.Reservation {
    public func create(
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        resourceId: String,
        reservation: Amazon.`Selling Partner`.Services.Reservation
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.CreateReservationResponse {
        try await self.contract.reservation.create(
            AmazonSellingPartnerServicesContracts.API.Reservation.Request.CreateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerServicesContracts.API.Reservation.Request.Create(resourceId: resourceId, reservation: reservation)
        ).body
    }

    public func createReply(
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        resourceId: String,
        reservation: Amazon.`Selling Partner`.Services.Reservation
    ) async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CreateHeaders, Amazon.`Selling Partner`.Services.CreateReservationResponse>
    {
        try await self.contract.reservation.create(
            AmazonSellingPartnerServicesContracts.API.Reservation.Request.CreateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerServicesContracts.API.Reservation.Request.Create(resourceId: resourceId, reservation: reservation)
        )
    }
}
