public import Amazon_Selling_Partner_Services_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path {
    public struct ReservationId: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let reservationId: String
    }
}

extension Amazon.`Selling Partner`.Services.Path {
    public func reservationId(_ reservationId: String) -> Amazon.`Selling Partner`.Services.Path.ReservationId { .init(contract: contract, reservationId: reservationId) }
}

extension Amazon.`Selling Partner`.Services.Path.ReservationId {
    public func update(
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        resourceId: String,
        reservation: Amazon.`Selling Partner`.Services.Reservation
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.UpdateReservationResponse {
        try await self.contract.reservation.update(
            reservationId: self.reservationId,
            AmazonSellingPartnerServicesContracts.API.Reservation.Request.UpdateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerServicesContracts.API.Reservation.Request.Update(resourceId: resourceId, reservation: reservation)
        ).body
    }

    public func cancel(
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.CancelReservationResponse {
        try await self.contract.reservation.cancel(reservationId: self.reservationId, AmazonSellingPartnerServicesContracts.API.Reservation.Request.CancelQuery(marketplaceIds: marketplaceIds)).body
    }

    public func updateReply(
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        resourceId: String,
        reservation: Amazon.`Selling Partner`.Services.Reservation
    ) async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.Reservation.Reply.UpdateHeaders, Amazon.`Selling Partner`.Services.UpdateReservationResponse>
    {
        try await self.contract.reservation.update(
            reservationId: self.reservationId,
            AmazonSellingPartnerServicesContracts.API.Reservation.Request.UpdateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerServicesContracts.API.Reservation.Request.Update(resourceId: resourceId, reservation: reservation)
        )
    }

    public func cancelReply(
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>
    ) async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CancelHeaders, Amazon.`Selling Partner`.Services.CancelReservationResponse>
    {
        try await self.contract.reservation.cancel(reservationId: self.reservationId, AmazonSellingPartnerServicesContracts.API.Reservation.Request.CancelQuery(marketplaceIds: marketplaceIds))
    }
}
