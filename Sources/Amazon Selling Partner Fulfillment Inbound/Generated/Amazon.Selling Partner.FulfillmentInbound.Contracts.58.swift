public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct ContentUpdatePreviews: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public var contentUpdatePreviews: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.ContentUpdatePreviews {
        .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.ContentUpdatePreviews {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ListShipmentContentUpdatePreviewsResponse {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.list(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        ).body
    }

    public func generate(
        boxes: [Amazon.`Selling Partner`.FulfillmentInbound.BoxUpdateInput],
        items: [Amazon.`Selling Partner`.FulfillmentInbound.ItemInput]
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.GenerateShipmentContentUpdatePreviewsResponse {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.generate(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Request.Generate(boxes: boxes, items: items)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Reply.ListHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.ListShipmentContentUpdatePreviewsResponse
        >
    {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.list(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        )
    }

    public func generateReply(
        boxes: [Amazon.`Selling Partner`.FulfillmentInbound.BoxUpdateInput],
        items: [Amazon.`Selling Partner`.FulfillmentInbound.ItemInput]
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Reply.GenerateHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.GenerateShipmentContentUpdatePreviewsResponse
        >
    {
        try await self.contract.inboundPlans.shipments.contentUpdatePreviews.generate(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Request.Generate(boxes: boxes, items: items)
        )
    }
}
