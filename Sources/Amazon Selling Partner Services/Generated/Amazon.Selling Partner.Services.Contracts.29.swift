public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path.ServiceJob.Appointment {
    public struct Resources: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
        package let appointmentId: String
    }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob.Appointment {
    public var resources: Amazon.`Selling Partner`.Services.Path.ServiceJob.Appointment.Resources { .init(contract: contract, serviceJobId: serviceJobId, appointmentId: appointmentId) }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob.Appointment.Resources {
    public func assign(
        resources: [Amazon.`Selling Partner`.Services.AppointmentResource]
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.AssignAppointmentResourcesResponse {
        try await self.contract.serviceJobs.appointments.resources.assign(
            serviceJobId: self.serviceJobId,
            appointmentId: self.appointmentId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Request.Assign(resources: resources)
        ).body
    }

    public func assignReply(
        resources: [Amazon.`Selling Partner`.Services.AppointmentResource]
    ) async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Reply.AssignHeaders, Amazon.`Selling Partner`.Services.AssignAppointmentResourcesResponse>
    {
        try await self.contract.serviceJobs.appointments.resources.assign(
            serviceJobId: self.serviceJobId,
            appointmentId: self.appointmentId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Request.Assign(resources: resources)
        )
    }
}
