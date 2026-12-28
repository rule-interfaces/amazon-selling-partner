public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path.ServiceResource.Capacity {
    public struct Fixed: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let resourceId: String
    }
}

extension Amazon.SellingPartner.Services.Path.ServiceResource.Capacity {
    public var fixed: Amazon.SellingPartner.Services.Path.ServiceResource.Capacity.Fixed { .init(contract: contract, resourceId: resourceId) }
}

extension Amazon.SellingPartner.Services.Path.ServiceResource.Capacity.Fixed {
    public func get(
        _ query: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Request.GetQuery,
        _ request: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Request.Get
    ) async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.FixedSlotCapacity {
        try await self.contract.serviceResources.capacity.fixed.get(resourceId: self.resourceId, query, request).body
    }

    public func getReply(
        _ query: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Request.GetQuery,
        _ request: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Request.Get
    ) async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Reply.GetHeaders, Amazon.SellingPartner.Services.FixedSlotCapacity>
    {
        try await self.contract.serviceResources.capacity.fixed.get(resourceId: self.resourceId, query, request)
    }
}
