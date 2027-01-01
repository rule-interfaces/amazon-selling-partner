public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct ContentUpdatePreview: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
        package let contentUpdatePreviewId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public func contentUpdatePreview(_ contentUpdatePreviewId: String) -> Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.ContentUpdatePreview {
        .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId, contentUpdatePreviewId: contentUpdatePreviewId)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.ContentUpdatePreview {
    public func get() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ContentUpdatePreview {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.get(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            contentUpdatePreviewId: self.contentUpdatePreviewId
        ).body
    }

    public func confirm() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ConfirmShipmentContentUpdatePreviewResponse {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.confirm(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            contentUpdatePreviewId: self.contentUpdatePreviewId
        ).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Reply.GetHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.ContentUpdatePreview
        >
    {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.get(inboundPlanId: self.inboundPlanId, shipmentId: self.shipmentId, contentUpdatePreviewId: self.contentUpdatePreviewId)
    }

    public func confirmReply() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Reply.ConfirmHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.ConfirmShipmentContentUpdatePreviewResponse
        >
    {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.confirm(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            contentUpdatePreviewId: self.contentUpdatePreviewId
        )
    }
}
