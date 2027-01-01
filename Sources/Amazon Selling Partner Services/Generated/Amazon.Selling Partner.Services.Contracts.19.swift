public import Amazon_Selling_Partner_Services_Types

extension Amazon.`Selling Partner`.Services.Path {
    public struct ServiceResources: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
    }
}

extension Amazon.`Selling Partner`.Services.Path {
    public var serviceResources: Amazon.`Selling Partner`.Services.Path.ServiceResources { .init(contract: contract) }
}
