public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct ContentUpdatePreview: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
        package let contentUpdatePreviewId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment {
    public func contentUpdatePreview(_ contentUpdatePreviewId: String) -> Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment.ContentUpdatePreview {
        .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId, contentUpdatePreviewId: contentUpdatePreviewId)
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment.ContentUpdatePreview {
    public func get() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.ContentUpdatePreview {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.get(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            contentUpdatePreviewId: self.contentUpdatePreviewId
        ).body
    }

    public func confirm() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.ConfirmShipmentContentUpdatePreviewResponse {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.confirm(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            contentUpdatePreviewId: self.contentUpdatePreviewId
        ).body
    }

    public func getReply() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Reply.GetHeaders,
            Amazon.SellingPartner.FulfillmentInbound.ContentUpdatePreview
        >
    {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.get(inboundPlanId: self.inboundPlanId, shipmentId: self.shipmentId, contentUpdatePreviewId: self.contentUpdatePreviewId)
    }

    public func confirmReply() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Reply.ConfirmHeaders,
            Amazon.SellingPartner.FulfillmentInbound.ConfirmShipmentContentUpdatePreviewResponse
        >
    {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.confirm(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            contentUpdatePreviewId: self.contentUpdatePreviewId
        )
    }
}
