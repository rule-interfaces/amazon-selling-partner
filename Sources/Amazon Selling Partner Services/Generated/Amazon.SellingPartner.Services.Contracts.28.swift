public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path.ServiceJob {
    public struct Appointment: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
        package let appointmentId: String
    }
}

extension Amazon.SellingPartner.Services.Path.ServiceJob {
    public func appointment(_ appointmentId: String) -> Amazon.SellingPartner.Services.Path.ServiceJob.Appointment {
        .init(contract: contract, serviceJobId: serviceJobId, appointmentId: appointmentId)
    }
}

extension Amazon.SellingPartner.Services.Path.ServiceJob.Appointment {
    public func reschedule(
        appointmentTime: Amazon.SellingPartner.Services.AppointmentTimeInput,
        rescheduleReasonCode: String
    ) async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.SetAppointmentResponse {
        try await self.contract.serviceJobs.appointments.reschedule(
            serviceJobId: self.serviceJobId,
            appointmentId: self.appointmentId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Reschedule(appointmentTime: appointmentTime, rescheduleReasonCode: rescheduleReasonCode)
        ).body
    }

    public func rescheduleReply(
        appointmentTime: Amazon.SellingPartner.Services.AppointmentTimeInput,
        rescheduleReasonCode: String
    ) async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reply.RescheduleHeaders, Amazon.SellingPartner.Services.SetAppointmentResponse>
    {
        try await self.contract.serviceJobs.appointments.reschedule(
            serviceJobId: self.serviceJobId,
            appointmentId: self.appointmentId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Reschedule(appointmentTime: appointmentTime, rescheduleReasonCode: rescheduleReasonCode)
        )
    }
}
