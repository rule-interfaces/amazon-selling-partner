public import Amazon_Selling_Partner_Services_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path.ServiceJob {
    public struct AppointmentSlots: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
    }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob {
    public var appointmentSlots: Amazon.`Selling Partner`.Services.Path.ServiceJob.AppointmentSlots { .init(contract: contract, serviceJobId: serviceJobId) }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob.AppointmentSlots {
    public func list(
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        startTime: String? = nil,
        endTime: String? = nil
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.GetAppointmentSlotsResponse {
        try await self.contract.serviceJobs.appointmentSlots.list(
            serviceJobId: self.serviceJobId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Request.ListQuery(marketplaceIds: marketplaceIds, startTime: startTime, endTime: endTime)
        ).body
    }

    public func listReply(
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        startTime: String? = nil,
        endTime: String? = nil
    ) async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Reply.ListHeaders, Amazon.`Selling Partner`.Services.GetAppointmentSlotsResponse>
    {
        try await self.contract.serviceJobs.appointmentSlots.list(
            serviceJobId: self.serviceJobId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Request.ListQuery(marketplaceIds: marketplaceIds, startTime: startTime, endTime: endTime)
        )
    }
}
