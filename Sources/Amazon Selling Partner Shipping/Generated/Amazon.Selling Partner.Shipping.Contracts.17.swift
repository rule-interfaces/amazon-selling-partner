public import Amazon_Selling_Partner_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Shipping.Path {
    public struct TrackingId: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
        package let trackingId: String
    }
}

extension Amazon.`Selling Partner`.Shipping.Path {
    public func trackingId(_ trackingId: String) -> Amazon.`Selling Partner`.Shipping.Path.TrackingId { .init(contract: contract, trackingId: trackingId) }
}

extension Amazon.`Selling Partner`.Shipping.Path.TrackingId {
    public func get() async throws(Amazon.`Selling Partner`.Shipping.Failure) -> Amazon.`Selling Partner`.Shipping.GetTrackingInformationResponse {
        try await self.contract.tracking.get(trackingId: self.trackingId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Tracking.Reply.GetHeaders, Amazon.`Selling Partner`.Shipping.GetTrackingInformationResponse>
    {
        try await self.contract.tracking.get(trackingId: self.trackingId)
    }
}
