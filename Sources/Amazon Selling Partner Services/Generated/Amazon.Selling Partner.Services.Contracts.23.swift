public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path {
    public struct ServiceJob: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
    }
}

extension Amazon.`Selling Partner`.Services.Path {
    public func serviceJob(_ serviceJobId: String) -> Amazon.`Selling Partner`.Services.Path.ServiceJob { .init(contract: contract, serviceJobId: serviceJobId) }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob {
    public func get() async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.GetServiceJobByServiceJobIdResponse {
        try await self.contract.serviceJobs.get(serviceJobId: self.serviceJobId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.GetHeaders, Amazon.`Selling Partner`.Services.GetServiceJobByServiceJobIdResponse>
    {
        try await self.contract.serviceJobs.get(serviceJobId: self.serviceJobId)
    }
}
