public import Amazon_Selling_Partner_Support_Types

extension Amazon.`Selling Partner`.Support {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerSupportContracts.API

        public init(_ api: AmazonSellingPartnerSupportContracts.API) { contract = api }
    }
}
