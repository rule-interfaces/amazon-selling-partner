public import Amazon_Selling_Partner_Services_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path {
    public struct AppointmentSlots: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
    }
}

extension Amazon.SellingPartner.Services.Path {
    public var appointmentSlots: Amazon.SellingPartner.Services.Path.AppointmentSlots { .init(contract: contract) }
}

extension Amazon.SellingPartner.Services.Path.AppointmentSlots {
    public func list(
        asin: String,
        storeId: String,
        marketplaceIds: Amazon.SellingPartner.Services.Joined<String>,
        startTime: String? = nil,
        endTime: String? = nil
    ) async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.GetAppointmentSlotsResponse {
        try await self.contract.appointmentSlots.list(
            AmazonSellingPartnerServicesContracts.API.AppointmentSlots.Request.ListQuery(asin: asin, storeId: storeId, marketplaceIds: marketplaceIds, startTime: startTime, endTime: endTime)
        ).body
    }

    public func listReply(
        asin: String,
        storeId: String,
        marketplaceIds: Amazon.SellingPartner.Services.Joined<String>,
        startTime: String? = nil,
        endTime: String? = nil
    ) async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.AppointmentSlots.Reply.ListHeaders, Amazon.SellingPartner.Services.GetAppointmentSlotsResponse>
    {
        try await self.contract.appointmentSlots.list(
            AmazonSellingPartnerServicesContracts.API.AppointmentSlots.Request.ListQuery(asin: asin, storeId: storeId, marketplaceIds: marketplaceIds, startTime: startTime, endTime: endTime)
        )
    }
}
