public import Amazon_Selling_Partner_Services_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path {
    public struct ReservationId: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let reservationId: String
    }
}

extension Amazon.SellingPartner.Services.Path {
    public func reservationId(_ reservationId: String) -> Amazon.SellingPartner.Services.Path.ReservationId { .init(contract: contract, reservationId: reservationId) }
}

extension Amazon.SellingPartner.Services.Path.ReservationId {
    public func update(
        marketplaceIds: Amazon.SellingPartner.Services.Joined<String>,
        resourceId: String,
        reservation: Amazon.SellingPartner.Services.Reservation
    ) async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.UpdateReservationResponse {
        try await self.contract.reservation.update(
            reservationId: self.reservationId,
            AmazonSellingPartnerServicesContracts.API.Reservation.Request.UpdateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerServicesContracts.API.Reservation.Request.Update(resourceId: resourceId, reservation: reservation)
        ).body
    }

    public func cancel(marketplaceIds: Amazon.SellingPartner.Services.Joined<String>) async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.CancelReservationResponse {
        try await self.contract.reservation.cancel(reservationId: self.reservationId, AmazonSellingPartnerServicesContracts.API.Reservation.Request.CancelQuery(marketplaceIds: marketplaceIds)).body
    }

    public func updateReply(
        marketplaceIds: Amazon.SellingPartner.Services.Joined<String>,
        resourceId: String,
        reservation: Amazon.SellingPartner.Services.Reservation
    ) async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.Reservation.Reply.UpdateHeaders, Amazon.SellingPartner.Services.UpdateReservationResponse>
    {
        try await self.contract.reservation.update(
            reservationId: self.reservationId,
            AmazonSellingPartnerServicesContracts.API.Reservation.Request.UpdateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerServicesContracts.API.Reservation.Request.Update(resourceId: resourceId, reservation: reservation)
        )
    }

    public func cancelReply(
        marketplaceIds: Amazon.SellingPartner.Services.Joined<String>
    ) async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CancelHeaders, Amazon.SellingPartner.Services.CancelReservationResponse>
    {
        try await self.contract.reservation.cancel(reservationId: self.reservationId, AmazonSellingPartnerServicesContracts.API.Reservation.Request.CancelQuery(marketplaceIds: marketplaceIds))
    }
}
