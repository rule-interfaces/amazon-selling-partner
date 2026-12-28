public import Amazon_Selling_Partner_Tracking_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Tracking.Path.Shipments {
    public struct Track: Sendable {
        package let contract: AmazonSellingPartnerTrackingContracts.API
    }
}

extension Amazon.SellingPartner.Tracking.Path.Shipments {
    public var track: Amazon.SellingPartner.Tracking.Path.Shipments.Track { .init(contract: contract) }
}

extension Amazon.SellingPartner.Tracking.Path.Shipments.Track {
    public func get(
        _ query: AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetQuery,
        _ headers: AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetHeaders
    ) async throws(Amazon.SellingPartner.Tracking.Failure) -> Amazon.SellingPartner.Tracking.GetShipmentTrackingResponse {
        try await self.contract.shipments.track.get(query, headers).body
    }

    public func getReply(
        _ query: AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetQuery,
        _ headers: AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetHeaders
    ) async throws(Amazon.SellingPartner.Tracking.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Reply.GetHeaders, Amazon.SellingPartner.Tracking.GetShipmentTrackingResponse>
    {
        try await self.contract.shipments.track.get(query, headers)
    }
}
