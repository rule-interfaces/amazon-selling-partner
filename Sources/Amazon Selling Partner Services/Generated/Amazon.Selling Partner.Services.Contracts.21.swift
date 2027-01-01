public import Amazon_Selling_Partner_Services_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path {
    public struct AppointmentSlots: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
    }
}

extension Amazon.`Selling Partner`.Services.Path {
    public var appointmentSlots: Amazon.`Selling Partner`.Services.Path.AppointmentSlots { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Services.Path.AppointmentSlots {
    public func list(
        asin: String,
        storeId: String,
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        startTime: String? = nil,
        endTime: String? = nil
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.GetAppointmentSlotsResponse {
        try await self.contract.appointmentSlots.list(
            AmazonSellingPartnerServicesContracts.API.AppointmentSlots.Request.ListQuery(asin: asin, storeId: storeId, marketplaceIds: marketplaceIds, startTime: startTime, endTime: endTime)
        ).body
    }

    public func listReply(
        asin: String,
        storeId: String,
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        startTime: String? = nil,
        endTime: String? = nil
    ) async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.AppointmentSlots.Reply.ListHeaders, Amazon.`Selling Partner`.Services.GetAppointmentSlotsResponse>
    {
        try await self.contract.appointmentSlots.list(
            AmazonSellingPartnerServicesContracts.API.AppointmentSlots.Request.ListQuery(asin: asin, storeId: storeId, marketplaceIds: marketplaceIds, startTime: startTime, endTime: endTime)
        )
    }
}
