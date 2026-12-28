public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path {
    public struct InboundPlan: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path {
    public func inboundPlan(_ inboundPlanId: String) -> Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan { .init(contract: contract, inboundPlanId: inboundPlanId) }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public func get() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.InboundPlan {
        try await self.contract.inboundPlans.get(inboundPlanId: self.inboundPlanId).body
    }

    public func setPackingInformation(
        packageGroupings: [Amazon.SellingPartner.FulfillmentInbound.PackageGroupingInput]
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.SetPackingInformationResponse {
        try await self.contract.inboundPlans.setPackingInformation(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.SetPackingInformation(packageGroupings: packageGroupings)
        ).body
    }

    public func getReply() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.GetHeaders, Amazon.SellingPartner.FulfillmentInbound.InboundPlan>
    {
        try await self.contract.inboundPlans.get(inboundPlanId: self.inboundPlanId)
    }

    public func setPackingInformationReply(
        packageGroupings: [Amazon.SellingPartner.FulfillmentInbound.PackageGroupingInput]
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.SetPackingInformationHeaders,
            Amazon.SellingPartner.FulfillmentInbound.SetPackingInformationResponse
        >
    {
        try await self.contract.inboundPlans.setPackingInformation(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.SetPackingInformation(packageGroupings: packageGroupings)
        )
    }
}
