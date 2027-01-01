public import Amazon_Selling_Partner_Uploads_Types

extension Amazon.`Selling Partner`.Uploads {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerUploadsContracts.API

        public init(_ api: AmazonSellingPartnerUploadsContracts.API) { contract = api }
    }
}
