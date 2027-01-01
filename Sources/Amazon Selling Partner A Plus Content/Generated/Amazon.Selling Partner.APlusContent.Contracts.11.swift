public import Amazon_Selling_Partner_A_Plus_Content_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.APlusContent.Path {
    public struct Media: Sendable {
        package let contract: AmazonSellingPartnerAPlusContentContracts.API
    }
}

extension Amazon.`Selling Partner`.APlusContent.Path {
    public var media: Amazon.`Selling Partner`.APlusContent.Path.Media { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.APlusContent.Path.Media {
    public func create(
        mediaType: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Create.MediaType,
        uploadDestinationId: String? = nil,
        mediaId: String? = nil,
        title: String? = nil,
        descriptions: [Amazon.`Selling Partner`.APlusContent.Description]? = nil,
        relatedMedia: [Amazon.`Selling Partner`.APlusContent.RelatedMediaInput]? = nil
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure) -> Amazon.`Selling Partner`.APlusContent.CreateMediaResponse {
        try await self.contract.media.create(
            AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Create(
                mediaType: mediaType,
                uploadDestinationId: uploadDestinationId,
                mediaId: mediaId,
                title: title,
                descriptions: descriptions,
                relatedMedia: relatedMedia
            )
        ).body
    }

    public func createReply(
        mediaType: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Create.MediaType,
        uploadDestinationId: String? = nil,
        mediaId: String? = nil,
        title: String? = nil,
        descriptions: [Amazon.`Selling Partner`.APlusContent.Description]? = nil,
        relatedMedia: [Amazon.`Selling Partner`.APlusContent.RelatedMediaInput]? = nil
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.CreateHeaders, Amazon.`Selling Partner`.APlusContent.CreateMediaResponse>
    {
        try await self.contract.media.create(
            AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Create(
                mediaType: mediaType,
                uploadDestinationId: uploadDestinationId,
                mediaId: mediaId,
                title: title,
                descriptions: descriptions,
                relatedMedia: relatedMedia
            )
        )
    }
}
