public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.TransportationOptions {
    public struct Confirmation: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.TransportationOptions {
    public var confirmation: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.TransportationOptions.Confirmation { .init(contract: contract, inboundPlanId: inboundPlanId) }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.TransportationOptions.Confirmation {
    public func callAsFunction(
        transportationSelections: [Amazon.`Selling Partner`.FulfillmentInbound.TransportationSelection]
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ConfirmTransportationOptionsResponse {
        try await self.contract.inboundPlans.transportationOptions.confirmation(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Confirmation.RequestValues.CallAsFunction(transportationSelections: transportationSelections)
        ).body
    }

    public func reply(
        transportationSelections: [Amazon.`Selling Partner`.FulfillmentInbound.TransportationSelection]
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Confirmation.Reply.CallAsFunctionHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.ConfirmTransportationOptionsResponse
        >
    {
        try await self.contract.inboundPlans.transportationOptions.confirmation(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Confirmation.RequestValues.CallAsFunction(transportationSelections: transportationSelections)
        )
    }
}
