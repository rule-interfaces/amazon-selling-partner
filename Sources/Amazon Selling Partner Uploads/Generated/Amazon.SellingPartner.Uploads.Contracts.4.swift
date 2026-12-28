public import Amazon_Selling_Partner_Uploads_Types

extension Amazon.SellingPartner.Uploads.Path {
    public struct UploadDestinations: Sendable {
        package let contract: AmazonSellingPartnerUploadsContracts.API
    }
}

extension Amazon.SellingPartner.Uploads.Path {
    public var uploadDestinations: Amazon.SellingPartner.Uploads.Path.UploadDestinations { .init(contract: contract) }
}
