public import Amazon_Selling_Partner_Uploads_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Uploads.Path {
    public struct UploadDestination: Sendable {
        package let contract: AmazonSellingPartnerUploadsContracts.API
        package let resource: String
    }
}

extension Amazon.SellingPartner.Uploads.Path {
    public func uploadDestination(_ resource: String) -> Amazon.SellingPartner.Uploads.Path.UploadDestination { .init(contract: contract, resource: resource) }
}

extension Amazon.SellingPartner.Uploads.Path.UploadDestination {
    public func create(
        marketplaceIds: Amazon.SellingPartner.Uploads.Joined<String>,
        contentMd5: String,
        contentType: String? = nil
    ) async throws(Amazon.SellingPartner.Uploads.Failure) -> Amazon.SellingPartner.Uploads.CreateUploadDestinationResponse {
        try await self.contract.uploadDestinations.create(
            resource: self.resource,
            AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Request.CreateQuery(marketplaceIds: marketplaceIds, contentMd5: contentMd5, contentType: contentType)
        ).body
    }

    public func createReply(
        marketplaceIds: Amazon.SellingPartner.Uploads.Joined<String>,
        contentMd5: String,
        contentType: String? = nil
    ) async throws(Amazon.SellingPartner.Uploads.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Reply.CreateHeaders, Amazon.SellingPartner.Uploads.CreateUploadDestinationResponse>
    {
        try await self.contract.uploadDestinations.create(
            resource: self.resource,
            AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Request.CreateQuery(marketplaceIds: marketplaceIds, contentMd5: contentMd5, contentType: contentType)
        )
    }
}
