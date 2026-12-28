public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path.ServiceJob {
    public struct Completions: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
    }
}

extension Amazon.SellingPartner.Services.Path.ServiceJob {
    public var completions: Amazon.SellingPartner.Services.Path.ServiceJob.Completions { .init(contract: contract, serviceJobId: serviceJobId) }
}

extension Amazon.SellingPartner.Services.Path.ServiceJob.Completions {
    public func callAsFunction() async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.CompleteServiceJobByServiceJobIdResponse {
        try await self.contract.serviceJobs.completions(serviceJobId: self.serviceJobId).body
    }

    public func reply() async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Completions.Reply.CallAsFunctionHeaders, Amazon.SellingPartner.Services.CompleteServiceJobByServiceJobIdResponse>
    {
        try await self.contract.serviceJobs.completions(serviceJobId: self.serviceJobId)
    }
}
