public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public struct TransportationOptions: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public var transportationOptions: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.TransportationOptions { .init(contract: contract, inboundPlanId: inboundPlanId) }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.TransportationOptions {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil,
        placementOptionId: String? = nil,
        shipmentId: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ListTransportationOptionsResponse {
        try await self.contract.inboundPlans.transportationOptions.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Request.ListQuery(
                pageSize: pageSize,
                paginationToken: paginationToken,
                placementOptionId: placementOptionId,
                shipmentId: shipmentId
            )
        ).body
    }

    public func generate(
        placementOptionId: String,
        shipmentTransportationConfigurations: [Amazon.`Selling Partner`.FulfillmentInbound.ShipmentTransportationConfiguration]
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.GenerateTransportationOptionsResponse {
        try await self.contract.inboundPlans.transportationOptions.generate(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Request.Generate(
                placementOptionId: placementOptionId,
                shipmentTransportationConfigurations: shipmentTransportationConfigurations
            )
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil,
        placementOptionId: String? = nil,
        shipmentId: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Reply.ListHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.ListTransportationOptionsResponse
        >
    {
        try await self.contract.inboundPlans.transportationOptions.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Request.ListQuery(
                pageSize: pageSize,
                paginationToken: paginationToken,
                placementOptionId: placementOptionId,
                shipmentId: shipmentId
            )
        )
    }

    public func generateReply(
        placementOptionId: String,
        shipmentTransportationConfigurations: [Amazon.`Selling Partner`.FulfillmentInbound.ShipmentTransportationConfiguration]
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Reply.GenerateHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.GenerateTransportationOptionsResponse
        >
    {
        try await self.contract.inboundPlans.transportationOptions.generate(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Request.Generate(
                placementOptionId: placementOptionId,
                shipmentTransportationConfigurations: shipmentTransportationConfigurations
            )
        )
    }
}
