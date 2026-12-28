public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path.ServiceResource.Capacity {
    public struct Range: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let resourceId: String
    }
}

extension Amazon.SellingPartner.Services.Path.ServiceResource.Capacity {
    public var range: Amazon.SellingPartner.Services.Path.ServiceResource.Capacity.Range { .init(contract: contract, resourceId: resourceId) }
}

extension Amazon.SellingPartner.Services.Path.ServiceResource.Capacity.Range {
    public func get(
        _ query: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request.GetQuery,
        _ request: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request.Get
    ) async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.RangeSlotCapacity {
        try await self.contract.serviceResources.capacity.range.get(resourceId: self.resourceId, query, request).body
    }

    public func getReply(
        _ query: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request.GetQuery,
        _ request: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request.Get
    ) async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Reply.GetHeaders, Amazon.SellingPartner.Services.RangeSlotCapacity>
    {
        try await self.contract.serviceResources.capacity.range.get(resourceId: self.resourceId, query, request)
    }
}
