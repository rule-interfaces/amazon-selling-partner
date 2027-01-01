public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path.ServiceJob.Appointment {
    public struct Fulfillment: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
        package let appointmentId: String
    }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob.Appointment {
    public var fulfillment: Amazon.`Selling Partner`.Services.Path.ServiceJob.Appointment.Fulfillment { .init(contract: contract, serviceJobId: serviceJobId, appointmentId: appointmentId) }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob.Appointment.Fulfillment {
    public func set(
        estimatedArrivalTime: Amazon.`Selling Partner`.Services.DateTimeRange? = nil,
        fulfillmentTime: Amazon.`Selling Partner`.Services.FulfillmentTime? = nil,
        appointmentResources: [Amazon.`Selling Partner`.Services.AppointmentResource]? = nil,
        fulfillmentDocuments: [Amazon.`Selling Partner`.Services.FulfillmentDocument]? = nil
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> String {
        try await self.contract.serviceJobs.appointments.fulfillment.set(
            serviceJobId: self.serviceJobId,
            appointmentId: self.appointmentId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Request.Set(
                estimatedArrivalTime: estimatedArrivalTime,
                fulfillmentTime: fulfillmentTime,
                appointmentResources: appointmentResources,
                fulfillmentDocuments: fulfillmentDocuments
            )
        ).body
    }

    public func setReply(
        estimatedArrivalTime: Amazon.`Selling Partner`.Services.DateTimeRange? = nil,
        fulfillmentTime: Amazon.`Selling Partner`.Services.FulfillmentTime? = nil,
        appointmentResources: [Amazon.`Selling Partner`.Services.AppointmentResource]? = nil,
        fulfillmentDocuments: [Amazon.`Selling Partner`.Services.FulfillmentDocument]? = nil
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Reply.SetHeaders, String> {
        try await self.contract.serviceJobs.appointments.fulfillment.set(
            serviceJobId: self.serviceJobId,
            appointmentId: self.appointmentId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Request.Set(
                estimatedArrivalTime: estimatedArrivalTime,
                fulfillmentTime: fulfillmentTime,
                appointmentResources: appointmentResources,
                fulfillmentDocuments: fulfillmentDocuments
            )
        )
    }
}
