public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path {
    public struct Reservation: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
    }
}

extension Amazon.SellingPartner.Services.Path {
    public var reservation: Amazon.SellingPartner.Services.Path.Reservation { .init(contract: contract) }
}

extension Amazon.SellingPartner.Services.Path.Reservation {
    public func create(
        _ query: AmazonSellingPartnerServicesContracts.API.Reservation.Request.CreateQuery,
        _ request: AmazonSellingPartnerServicesContracts.API.Reservation.Request.Create
    ) async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.CreateReservationResponse {
        try await self.contract.reservation.create(query, request).body
    }

    public func createReply(
        _ query: AmazonSellingPartnerServicesContracts.API.Reservation.Request.CreateQuery,
        _ request: AmazonSellingPartnerServicesContracts.API.Reservation.Request.Create
    ) async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.Reservation.Reply.CreateHeaders, Amazon.SellingPartner.Services.CreateReservationResponse>
    {
        try await self.contract.reservation.create(query, request)
    }
}
