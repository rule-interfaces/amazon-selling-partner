public import Amazon_Selling_Partner_Services_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path.ServiceResource {
    public struct Schedules: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let resourceId: String
    }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceResource {
    public var schedules: Amazon.`Selling Partner`.Services.Path.ServiceResource.Schedules { .init(contract: contract, resourceId: resourceId) }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceResource.Schedules {
    public func update(
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        schedules: [Amazon.`Selling Partner`.Services.AvailabilityRecord]
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.UpdateScheduleResponse {
        try await self.contract.serviceResources.schedules.update(
            resourceId: self.resourceId,
            AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request.UpdateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request.Update(schedules: schedules)
        ).body
    }

    public func updateReply(
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        schedules: [Amazon.`Selling Partner`.Services.AvailabilityRecord]
    ) async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Reply.UpdateHeaders, Amazon.`Selling Partner`.Services.UpdateScheduleResponse>
    {
        try await self.contract.serviceResources.schedules.update(
            resourceId: self.resourceId,
            AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request.UpdateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request.Update(schedules: schedules)
        )
    }
}
