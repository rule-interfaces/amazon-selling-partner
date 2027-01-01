public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path.ServiceJob {
    public struct Completions: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
    }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob {
    public var completions: Amazon.`Selling Partner`.Services.Path.ServiceJob.Completions { .init(contract: contract, serviceJobId: serviceJobId) }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob.Completions {
    public func callAsFunction() async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.CompleteServiceJobByServiceJobIdResponse {
        try await self.contract.serviceJobs.completions(serviceJobId: self.serviceJobId).body
    }

    public func reply() async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Completions.Reply.CallAsFunctionHeaders, Amazon.`Selling Partner`.Services.CompleteServiceJobByServiceJobIdResponse>
    {
        try await self.contract.serviceJobs.completions(serviceJobId: self.serviceJobId)
    }
}
