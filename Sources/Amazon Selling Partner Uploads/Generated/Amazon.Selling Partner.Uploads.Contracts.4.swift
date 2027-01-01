public import Amazon_Selling_Partner_Uploads_Types

extension Amazon.`Selling Partner`.Uploads.Path {
    public struct UploadDestinations: Sendable {
        package let contract: AmazonSellingPartnerUploadsContracts.API
    }
}

extension Amazon.`Selling Partner`.Uploads.Path {
    public var uploadDestinations: Amazon.`Selling Partner`.Uploads.Path.UploadDestinations { .init(contract: contract) }
}
