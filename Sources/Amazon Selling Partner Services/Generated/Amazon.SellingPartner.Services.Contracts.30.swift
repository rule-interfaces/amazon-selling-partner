public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path.ServiceJob.Appointment {
    public struct Fulfillment: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
        package let appointmentId: String
    }
}

extension Amazon.SellingPartner.Services.Path.ServiceJob.Appointment {
    public var fulfillment: Amazon.SellingPartner.Services.Path.ServiceJob.Appointment.Fulfillment { .init(contract: contract, serviceJobId: serviceJobId, appointmentId: appointmentId) }
}

extension Amazon.SellingPartner.Services.Path.ServiceJob.Appointment.Fulfillment {
    public func set(
        estimatedArrivalTime: Amazon.SellingPartner.Services.DateTimeRange? = nil,
        fulfillmentTime: Amazon.SellingPartner.Services.FulfillmentTime? = nil,
        appointmentResources: [Amazon.SellingPartner.Services.AppointmentResource]? = nil,
        fulfillmentDocuments: [Amazon.SellingPartner.Services.FulfillmentDocument]? = nil
    ) async throws(Amazon.SellingPartner.Services.Failure) -> String {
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
        estimatedArrivalTime: Amazon.SellingPartner.Services.DateTimeRange? = nil,
        fulfillmentTime: Amazon.SellingPartner.Services.FulfillmentTime? = nil,
        appointmentResources: [Amazon.SellingPartner.Services.AppointmentResource]? = nil,
        fulfillmentDocuments: [Amazon.SellingPartner.Services.FulfillmentDocument]? = nil
    ) async throws(Amazon.SellingPartner.Services.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Reply.SetHeaders, String> {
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
