public import Amazon_Selling_Partner_Services_Types

extension Amazon.SellingPartner.Services.Path {
    public struct ServiceResources: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
    }
}

extension Amazon.SellingPartner.Services.Path {
    public var serviceResources: Amazon.SellingPartner.Services.Path.ServiceResources { .init(contract: contract) }
}
