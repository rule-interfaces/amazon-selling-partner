public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct ContentUpdatePreviews: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment {
    public var contentUpdatePreviews: Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment.ContentUpdatePreviews {
        .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId)
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment.ContentUpdatePreviews {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.ListShipmentContentUpdatePreviewsResponse {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.list(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        ).body
    }

    public func generate(
        boxes: [Amazon.SellingPartner.FulfillmentInbound.BoxUpdateInput],
        items: [Amazon.SellingPartner.FulfillmentInbound.ItemInput]
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.GenerateShipmentContentUpdatePreviewsResponse {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.generate(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Request.Generate(boxes: boxes, items: items)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Reply.ListHeaders,
            Amazon.SellingPartner.FulfillmentInbound.ListShipmentContentUpdatePreviewsResponse
        >
    {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.list(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        )
    }

    public func generateReply(
        boxes: [Amazon.SellingPartner.FulfillmentInbound.BoxUpdateInput],
        items: [Amazon.SellingPartner.FulfillmentInbound.ItemInput]
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Reply.GenerateHeaders,
            Amazon.SellingPartner.FulfillmentInbound.GenerateShipmentContentUpdatePreviewsResponse
        >
    {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.generate(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Request.Generate(boxes: boxes, items: items)
        )
    }
}
