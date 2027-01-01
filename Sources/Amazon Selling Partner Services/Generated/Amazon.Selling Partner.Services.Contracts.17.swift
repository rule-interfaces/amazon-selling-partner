public import Amazon_Selling_Partner_Services_Types

extension Amazon.`Selling Partner`.Services {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API

        public init(_ api: AmazonSellingPartnerServicesContracts.API) { contract = api }
    }
}
