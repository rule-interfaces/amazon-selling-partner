public import Amazon_Selling_Partner_Services_Types

extension Amazon.SellingPartner.Services.Path.ServiceResource {
    public struct Capacity: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let resourceId: String
    }
}

extension Amazon.SellingPartner.Services.Path.ServiceResource {
    public var capacity: Amazon.SellingPartner.Services.Path.ServiceResource.Capacity { .init(contract: contract, resourceId: resourceId) }
}
