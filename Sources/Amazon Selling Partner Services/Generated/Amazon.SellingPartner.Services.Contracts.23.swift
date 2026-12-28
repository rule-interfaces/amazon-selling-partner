public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path {
    public struct ServiceJob: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
    }
}

extension Amazon.SellingPartner.Services.Path {
    public func serviceJob(_ serviceJobId: String) -> Amazon.SellingPartner.Services.Path.ServiceJob { .init(contract: contract, serviceJobId: serviceJobId) }
}

extension Amazon.SellingPartner.Services.Path.ServiceJob {
    public func get() async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.GetServiceJobByServiceJobIdResponse {
        try await self.contract.serviceJobs.get(serviceJobId: self.serviceJobId).body
    }

    public func getReply() async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.GetHeaders, Amazon.SellingPartner.Services.GetServiceJobByServiceJobIdResponse>
    {
        try await self.contract.serviceJobs.get(serviceJobId: self.serviceJobId)
    }
}
