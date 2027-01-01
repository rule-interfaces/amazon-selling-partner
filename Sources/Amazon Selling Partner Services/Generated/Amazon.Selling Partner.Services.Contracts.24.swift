public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path.ServiceJob {
    public struct Cancellations: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
    }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob {
    public var cancellations: Amazon.`Selling Partner`.Services.Path.ServiceJob.Cancellations { .init(contract: contract, serviceJobId: serviceJobId) }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJob.Cancellations {
    public func callAsFunction(cancellationReasonCode: String) async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.CancelServiceJobByServiceJobIdResponse {
        try await self.contract.serviceJobs.cancellations(
            serviceJobId: self.serviceJobId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Cancellations.RequestValues.CallAsFunctionQuery(cancellationReasonCode: cancellationReasonCode)
        ).body
    }

    public func reply(
        cancellationReasonCode: String
    ) async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Cancellations.Reply.CallAsFunctionHeaders, Amazon.`Selling Partner`.Services.CancelServiceJobByServiceJobIdResponse>
    {
        try await self.contract.serviceJobs.cancellations(
            serviceJobId: self.serviceJobId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Cancellations.RequestValues.CallAsFunctionQuery(cancellationReasonCode: cancellationReasonCode)
        )
    }
}
