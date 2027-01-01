public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path.ServiceJob {
    public struct Appointments: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
    }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob {
    public var appointments: Amazon.`Selling Partner`.Services.Path.ServiceJob.Appointments { .init(contract: contract, serviceJobId: serviceJobId) }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob.Appointments {
    public func add(
        appointmentTime: Amazon.`Selling Partner`.Services.AppointmentTimeInput
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.SetAppointmentResponse {
        try await self.contract.serviceJobs.appointments.add(
            serviceJobId: self.serviceJobId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Add(appointmentTime: appointmentTime)
        ).body
    }

    public func addReply(
        appointmentTime: Amazon.`Selling Partner`.Services.AppointmentTimeInput
    ) async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.AddHeaders, Amazon.`Selling Partner`.Services.SetAppointmentResponse>
    {
        try await self.contract.serviceJobs.appointments.add(
            serviceJobId: self.serviceJobId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Add(appointmentTime: appointmentTime)
        )
    }
}
