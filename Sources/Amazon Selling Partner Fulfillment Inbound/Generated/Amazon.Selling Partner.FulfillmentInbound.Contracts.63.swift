public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct Pallets: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public var pallets: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.Pallets { .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId) }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.Pallets {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ListShipmentPalletsResponse {
        try await self.contract.inboundPlans.shipments.pallets.list(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Pallets.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Pallets.Reply.ListHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.ListShipmentPalletsResponse
        >
    {
        try await self.contract.inboundPlans.shipments.pallets.list(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Pallets.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        )
    }
}
