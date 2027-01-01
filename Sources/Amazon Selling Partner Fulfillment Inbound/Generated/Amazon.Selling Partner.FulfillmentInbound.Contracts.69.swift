public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct DeliveryWindowOption: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
        package let deliveryWindowOptionId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public func deliveryWindowOption(_ deliveryWindowOptionId: String) -> Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.DeliveryWindowOption {
        .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId, deliveryWindowOptionId: deliveryWindowOptionId)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.DeliveryWindowOption {
    public func confirm() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ConfirmDeliveryWindowOptionsResponse {
        try await self.contract.inboundPlans.shipments.deliveryWindowOptions.confirm(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            deliveryWindowOptionId: self.deliveryWindowOptionId
        ).body
    }

    public func confirmReply() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryWindowOptions.Reply.ConfirmHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.ConfirmDeliveryWindowOptionsResponse
        >
    {
        try await self.contract.inboundPlans.shipments.deliveryWindowOptions.confirm(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            deliveryWindowOptionId: self.deliveryWindowOptionId
        )
    }
}
