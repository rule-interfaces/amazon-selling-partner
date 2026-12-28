public import Amazon_Selling_Partner_Fulfillment_Inbound_V0_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInboundV0.Path.Shipment {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundV0Contracts.API
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInboundV0.Path.Shipment {
    public var items: Amazon.SellingPartner.FulfillmentInboundV0.Path.Shipment.Items { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.SellingPartner.FulfillmentInboundV0.Path.Shipment.Items {
    public func list(marketplaceId: String? = nil) async throws(Amazon.SellingPartner.FulfillmentInboundV0.Failure) -> Amazon.SellingPartner.FulfillmentInboundV0.GetShipmentItemsResponse {
        try await self.contract.shipments.items.list(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Items.Request.ListQuery(marketplaceId: marketplaceId)
        ).body
    }

    public func listReply(
        marketplaceId: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInboundV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Items.Reply.ListHeaders, Amazon.SellingPartner.FulfillmentInboundV0.GetShipmentItemsResponse>
    {
        try await self.contract.shipments.items.list(shipmentId: self.shipmentId, AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Items.Request.ListQuery(marketplaceId: marketplaceId))
    }
}
