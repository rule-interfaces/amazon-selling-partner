public import Amazon_Selling_Partner_Uploads_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Uploads.Path {
    public struct UploadDestination: Sendable {
        package let contract: AmazonSellingPartnerUploadsContracts.API
        package let resource: String
    }
}

extension Amazon.`Selling Partner`.Uploads.Path {
    public func uploadDestination(_ resource: String) -> Amazon.`Selling Partner`.Uploads.Path.UploadDestination { .init(contract: contract, resource: resource) }
}

extension Amazon.`Selling Partner`.Uploads.Path.UploadDestination {
    public func create(
        marketplaceIds: Amazon.`Selling Partner`.Uploads.Joined<String>,
        contentMd5: String,
        contentType: String? = nil
    ) async throws(Amazon.`Selling Partner`.Uploads.Failure) -> Amazon.`Selling Partner`.Uploads.CreateUploadDestinationResponse {
        try await self.contract.uploadDestinations.create(
            resource: self.resource,
            AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Request.CreateQuery(marketplaceIds: marketplaceIds, contentMd5: contentMd5, contentType: contentType)
        ).body
    }

    public func createReply(
        marketplaceIds: Amazon.`Selling Partner`.Uploads.Joined<String>,
        contentMd5: String,
        contentType: String? = nil
    ) async throws(Amazon.`Selling Partner`.Uploads.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Reply.CreateHeaders, Amazon.`Selling Partner`.Uploads.CreateUploadDestinationResponse>
    {
        try await self.contract.uploadDestinations.create(
            resource: self.resource,
            AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Request.CreateQuery(marketplaceIds: marketplaceIds, contentMd5: contentMd5, contentType: contentType)
        )
    }
}
