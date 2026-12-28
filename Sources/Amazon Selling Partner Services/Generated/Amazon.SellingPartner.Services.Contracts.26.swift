public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path.ServiceJob {
    public struct Appointments: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
    }
}

extension Amazon.SellingPartner.Services.Path.ServiceJob {
    public var appointments: Amazon.SellingPartner.Services.Path.ServiceJob.Appointments { .init(contract: contract, serviceJobId: serviceJobId) }
}

extension Amazon.SellingPartner.Services.Path.ServiceJob.Appointments {
    public func add(
        appointmentTime: Amazon.SellingPartner.Services.AppointmentTimeInput
    ) async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.SetAppointmentResponse {
        try await self.contract.serviceJobs.appointments.add(
            serviceJobId: self.serviceJobId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Add(appointmentTime: appointmentTime)
        ).body
    }

    public func addReply(
        appointmentTime: Amazon.SellingPartner.Services.AppointmentTimeInput
    ) async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.AddHeaders, Amazon.SellingPartner.Services.SetAppointmentResponse>
    {
        try await self.contract.serviceJobs.appointments.add(
            serviceJobId: self.serviceJobId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Add(appointmentTime: appointmentTime)
        )
    }
}
