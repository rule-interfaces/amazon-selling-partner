public import Amazon_Selling_Partner_Tracking_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Tracking.Path.Shipments {
    public struct Track: Sendable {
        package let contract: AmazonSellingPartnerTrackingContracts.API
    }
}

extension Amazon.`Selling Partner`.Tracking.Path.Shipments {
    public var track: Amazon.`Selling Partner`.Tracking.Path.Shipments.Track { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Tracking.Path.Shipments.Track {
    public func get(
        id: String? = nil,
        acsin: String? = nil,
        aftn: String? = nil,
        containerNumber: String? = nil,
        houseBillOfLadingNumber: String? = nil,
        proNumber: String? = nil,
        carrierTrackingTrackingNumber: String? = nil,
        carrierTrackingCarrierCode: String? = nil,
        acceptLanguage: String? = nil
    ) async throws(Amazon.`Selling Partner`.Tracking.Failure) -> Amazon.`Selling Partner`.Tracking.GetShipmentTrackingResponse {
        try await self.contract.shipments.track.get(
            AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetQuery(
                id: id,
                acsin: acsin,
                aftn: aftn,
                containerNumber: containerNumber,
                houseBillOfLadingNumber: houseBillOfLadingNumber,
                proNumber: proNumber,
                carrierTrackingTrackingNumber: carrierTrackingTrackingNumber,
                carrierTrackingCarrierCode: carrierTrackingCarrierCode
            ),
            AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetHeaders(acceptLanguage: acceptLanguage)
        ).body
    }

    public func getReply(
        id: String? = nil,
        acsin: String? = nil,
        aftn: String? = nil,
        containerNumber: String? = nil,
        houseBillOfLadingNumber: String? = nil,
        proNumber: String? = nil,
        carrierTrackingTrackingNumber: String? = nil,
        carrierTrackingCarrierCode: String? = nil,
        acceptLanguage: String? = nil
    ) async throws(Amazon.`Selling Partner`.Tracking.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Reply.GetHeaders, Amazon.`Selling Partner`.Tracking.GetShipmentTrackingResponse>
    {
        try await self.contract.shipments.track.get(
            AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetQuery(
                id: id,
                acsin: acsin,
                aftn: aftn,
                containerNumber: containerNumber,
                houseBillOfLadingNumber: houseBillOfLadingNumber,
                proNumber: proNumber,
                carrierTrackingTrackingNumber: carrierTrackingTrackingNumber,
                carrierTrackingCarrierCode: carrierTrackingCarrierCode
            ),
            AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Request.GetHeaders(acceptLanguage: acceptLanguage)
        )
    }
}
