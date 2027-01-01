public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct DeliveryWindowOptions: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public var deliveryWindowOptions: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.DeliveryWindowOptions {
        .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.DeliveryWindowOptions {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ListDeliveryWindowOptionsResponse {
        try await self.contract.inboundPlans.shipments.deliveryWindowOptions.list(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryWindowOptions.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        ).body
    }

    public func generate() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.GenerateDeliveryWindowOptionsResponse {
        try await self.contract.inboundPlans.shipments.deliveryWindowOptions.generate(inboundPlanId: self.inboundPlanId, shipmentId: self.shipmentId).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryWindowOptions.Reply.ListHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.ListDeliveryWindowOptionsResponse
        >
    {
        try await self.contract.inboundPlans.shipments.deliveryWindowOptions.list(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryWindowOptions.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        )
    }

    public func generateReply() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryWindowOptions.Reply.GenerateHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.GenerateDeliveryWindowOptionsResponse
        >
    {
        try await self.contract.inboundPlans.shipments.deliveryWindowOptions.generate(inboundPlanId: self.inboundPlanId, shipmentId: self.shipmentId)
    }
}
