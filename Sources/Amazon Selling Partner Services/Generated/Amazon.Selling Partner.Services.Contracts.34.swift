public import Amazon_Selling_Partner_Services_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.Services.Path.ServiceResource.Capacity {
    public struct Fixed: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let resourceId: String
    }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceResource.Capacity {
    public var fixed: Amazon.`Selling Partner`.Services.Path.ServiceResource.Capacity.Fixed { .init(contract: contract, resourceId: resourceId) }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceResource.Capacity.Fixed {
    public func get(
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        nextPageToken: String? = nil,
        capacityTypes: [AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Request.Get.CapacityTypes]? = nil,
        slotDuration: Int32? = nil
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.FixedSlotCapacity {
        try await self.contract.serviceResources.capacity.fixed.get(
            resourceId: self.resourceId,
            AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Request.GetQuery(marketplaceIds: marketplaceIds, nextPageToken: nextPageToken),
            AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Request.Get(
                startDateTime: startDateTime,
                endDateTime: endDateTime,
                capacityTypes: capacityTypes,
                slotDuration: slotDuration
            )
        ).body
    }

    public func getReply(
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        nextPageToken: String? = nil,
        capacityTypes: [AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Request.Get.CapacityTypes]? = nil,
        slotDuration: Int32? = nil
    ) async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Reply.GetHeaders, Amazon.`Selling Partner`.Services.FixedSlotCapacity>
    {
        try await self.contract.serviceResources.capacity.fixed.get(
            resourceId: self.resourceId,
            AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Request.GetQuery(marketplaceIds: marketplaceIds, nextPageToken: nextPageToken),
            AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Request.Get(
                startDateTime: startDateTime,
                endDateTime: endDateTime,
                capacityTypes: capacityTypes,
                slotDuration: slotDuration
            )
        )
    }
}
