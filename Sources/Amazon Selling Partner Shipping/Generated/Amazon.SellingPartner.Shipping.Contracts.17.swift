public import Amazon_Selling_Partner_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Shipping.Path {
    public struct TrackingId: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
        package let trackingId: String
    }
}

extension Amazon.SellingPartner.Shipping.Path {
    public func trackingId(_ trackingId: String) -> Amazon.SellingPartner.Shipping.Path.TrackingId { .init(contract: contract, trackingId: trackingId) }
}

extension Amazon.SellingPartner.Shipping.Path.TrackingId {
    public func get() async throws(Amazon.SellingPartner.Shipping.Failure) -> Amazon.SellingPartner.Shipping.GetTrackingInformationResponse {
        try await self.contract.tracking.get(trackingId: self.trackingId).body
    }

    public func getReply() async throws(Amazon.SellingPartner.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Tracking.Reply.GetHeaders, Amazon.SellingPartner.Shipping.GetTrackingInformationResponse>
    {
        try await self.contract.tracking.get(trackingId: self.trackingId)
    }
}
