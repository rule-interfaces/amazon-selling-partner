public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path {
    public struct Tracking: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path {
    public var tracking: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Tracking { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Tracking {
    public func get(
        packageNumber: Int32
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetPackageTrackingDetailsResponse {
        try await self.contract.tracking.get(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Request.GetQuery(packageNumber: packageNumber)).body
    }

    public func getReply(
        packageNumber: Int32
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Reply.GetHeaders, Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetPackageTrackingDetailsResponse>
    {
        try await self.contract.tracking.get(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Request.GetQuery(packageNumber: packageNumber))
    }
}
