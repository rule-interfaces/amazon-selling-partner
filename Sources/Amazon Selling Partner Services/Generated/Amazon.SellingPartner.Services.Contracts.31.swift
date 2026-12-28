public import Amazon_Selling_Partner_Services_Types

extension Amazon.SellingPartner.Services.Path {
    public struct ServiceResource: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
        package let resourceId: String
    }
}

extension Amazon.SellingPartner.Services.Path {
    public func serviceResource(_ resourceId: String) -> Amazon.SellingPartner.Services.Path.ServiceResource { .init(contract: contract, resourceId: resourceId) }
}
