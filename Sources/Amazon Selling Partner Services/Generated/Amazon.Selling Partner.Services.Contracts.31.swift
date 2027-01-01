public import Amazon_Selling_Partner_Services_Types

extension Amazon.`Selling Partner`.Services.Path {
    public struct ServiceResource: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let resourceId: String
    }
}

extension Amazon.`Selling Partner`.Services.Path {
    public func serviceResource(_ resourceId: String) -> Amazon.`Selling Partner`.Services.Path.ServiceResource { .init(contract: contract, resourceId: resourceId) }
}
