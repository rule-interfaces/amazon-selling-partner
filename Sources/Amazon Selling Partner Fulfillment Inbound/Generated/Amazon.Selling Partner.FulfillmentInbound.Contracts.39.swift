public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path {
    public struct InboundPlan: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path {
    public func inboundPlan(_ inboundPlanId: String) -> Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan { .init(contract: contract, inboundPlanId: inboundPlanId) }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public func get() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.InboundPlan {
        try await self.contract.inboundPlans.get(inboundPlanId: self.inboundPlanId).body
    }

    public func setPackingInformation(
        packageGroupings: [Amazon.`Selling Partner`.FulfillmentInbound.PackageGroupingInput]
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.SetPackingInformationResponse {
        try await self.contract.inboundPlans.setPackingInformation(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.SetPackingInformation(packageGroupings: packageGroupings)
        ).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.GetHeaders, Amazon.`Selling Partner`.FulfillmentInbound.InboundPlan>
    {
        try await self.contract.inboundPlans.get(inboundPlanId: self.inboundPlanId)
    }

    public func setPackingInformationReply(
        packageGroupings: [Amazon.`Selling Partner`.FulfillmentInbound.PackageGroupingInput]
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.SetPackingInformationHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.SetPackingInformationResponse
        >
    {
        try await self.contract.inboundPlans.setPackingInformation(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.SetPackingInformation(packageGroupings: packageGroupings)
        )
    }
}
