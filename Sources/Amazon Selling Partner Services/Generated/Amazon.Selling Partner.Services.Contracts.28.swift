public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path.ServiceJob {
    public struct Appointment: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
        package let appointmentId: String
    }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob {
    public func appointment(_ appointmentId: String) -> Amazon.`Selling Partner`.Services.Path.ServiceJob.Appointment {
        .init(contract: contract, serviceJobId: serviceJobId, appointmentId: appointmentId)
    }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob.Appointment {
    public func reschedule(
        appointmentTime: Amazon.`Selling Partner`.Services.AppointmentTimeInput,
        rescheduleReasonCode: String
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.SetAppointmentResponse {
        try await self.contract.serviceJobs.appointments.reschedule(
            serviceJobId: self.serviceJobId,
            appointmentId: self.appointmentId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Reschedule(appointmentTime: appointmentTime, rescheduleReasonCode: rescheduleReasonCode)
        ).body
    }

    public func rescheduleReply(
        appointmentTime: Amazon.`Selling Partner`.Services.AppointmentTimeInput,
        rescheduleReasonCode: String
    ) async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.RescheduleHeaders, Amazon.`Selling Partner`.Services.SetAppointmentResponse>
    {
        try await self.contract.serviceJobs.appointments.reschedule(
            serviceJobId: self.serviceJobId,
            appointmentId: self.appointmentId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Reschedule(appointmentTime: appointmentTime, rescheduleReasonCode: rescheduleReasonCode)
        )
    }
}
