public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path.ServiceJob {
    public struct Cancellations: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let serviceJobId: String
    }
}

extension Amazon.SellingPartner.Services.Path.ServiceJob {
    public var cancellations: Amazon.SellingPartner.Services.Path.ServiceJob.Cancellations { .init(contract: contract, serviceJobId: serviceJobId) }
}

extension Amazon.SellingPartner.Services.Path.ServiceJob.Cancellations {
    public func callAsFunction(cancellationReasonCode: String) async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.CancelServiceJobByServiceJobIdResponse {
        try await self.contract.serviceJobs.cancellations(
            serviceJobId: self.serviceJobId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Cancellations.RequestValues.CallAsFunctionQuery(cancellationReasonCode: cancellationReasonCode)
        ).body
    }

    public func reply(
        cancellationReasonCode: String
    ) async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Cancellations.Reply.CallAsFunctionHeaders, Amazon.SellingPartner.Services.CancelServiceJobByServiceJobIdResponse>
    {
        try await self.contract.serviceJobs.cancellations(
            serviceJobId: self.serviceJobId,
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Cancellations.RequestValues.CallAsFunctionQuery(cancellationReasonCode: cancellationReasonCode)
        )
    }
}
