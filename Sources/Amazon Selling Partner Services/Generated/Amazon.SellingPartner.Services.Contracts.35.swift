public import Amazon_Selling_Partner_Services_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path.ServiceResource {
    public struct Schedules: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let resourceId: String
    }
}

extension Amazon.SellingPartner.Services.Path.ServiceResource {
    public var schedules: Amazon.SellingPartner.Services.Path.ServiceResource.Schedules { .init(contract: contract, resourceId: resourceId) }
}

extension Amazon.SellingPartner.Services.Path.ServiceResource.Schedules {
    public func update(
        marketplaceIds: Amazon.SellingPartner.Services.Joined<String>,
        schedules: [Amazon.SellingPartner.Services.AvailabilityRecord]
    ) async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.UpdateScheduleResponse {
        try await self.contract.serviceResources.schedules.update(
            resourceId: self.resourceId,
            AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request.UpdateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request.Update(schedules: schedules)
        ).body
    }

    public func updateReply(
        marketplaceIds: Amazon.SellingPartner.Services.Joined<String>,
        schedules: [Amazon.SellingPartner.Services.AvailabilityRecord]
    ) async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Reply.UpdateHeaders, Amazon.SellingPartner.Services.UpdateScheduleResponse>
    {
        try await self.contract.serviceResources.schedules.update(
            resourceId: self.resourceId,
            AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request.UpdateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request.Update(schedules: schedules)
        )
    }
}
