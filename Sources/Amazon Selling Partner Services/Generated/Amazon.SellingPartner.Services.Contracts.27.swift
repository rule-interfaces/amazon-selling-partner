public import Amazon_Selling_Partner_Services_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path.ServiceJob {
    public struct AppointmentSlots: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
    }
}

extension Amazon.SellingPartner.Services.Path.ServiceJob {
    public var appointmentSlots: Amazon.SellingPartner.Services.Path.ServiceJob.AppointmentSlots { .init(contract: contract, serviceJobId: serviceJobId) }
}

extension Amazon.SellingPartner.Services.Path.ServiceJob.AppointmentSlots {
    public func list(
        marketplaceIds: Amazon.SellingPartner.Services.Joined<String>,
        startTime: String? = nil,
        endTime: String? = nil
    ) async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.GetAppointmentSlotsResponse {
        try await self.contract.serviceJobs.appointmentSlots.list(
            serviceJobId: self.serviceJobId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Request.ListQuery(marketplaceIds: marketplaceIds, startTime: startTime, endTime: endTime)
        ).body
    }

    public func listReply(
        marketplaceIds: Amazon.SellingPartner.Services.Joined<String>,
        startTime: String? = nil,
        endTime: String? = nil
    ) async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Reply.ListHeaders, Amazon.SellingPartner.Services.GetAppointmentSlotsResponse>
    {
        try await self.contract.serviceJobs.appointmentSlots.list(
            serviceJobId: self.serviceJobId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.Request.ListQuery(marketplaceIds: marketplaceIds, startTime: startTime, endTime: endTime)
        )
    }
}
