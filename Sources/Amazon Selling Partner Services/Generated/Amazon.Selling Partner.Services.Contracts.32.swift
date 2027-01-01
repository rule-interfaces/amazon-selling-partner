public import Amazon_Selling_Partner_Services_Types

extension Amazon.`Selling Partner`.Services.Path.ServiceResource {
    public struct Capacity: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let resourceId: String
    }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceResource {
    public var capacity: Amazon.`Selling Partner`.Services.Path.ServiceResource.Capacity { .init(contract: contract, resourceId: resourceId) }
}
