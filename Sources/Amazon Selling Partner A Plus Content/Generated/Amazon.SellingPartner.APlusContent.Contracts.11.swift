public import Amazon_Selling_Partner_A_Plus_Content_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.APlusContent.Path {
    public struct Media: Sendable {
        package let contract: AmazonSellingPartnerAPlusContentContracts.API
    }
}

extension Amazon.SellingPartner.APlusContent.Path {
    public var media: Amazon.SellingPartner.APlusContent.Path.Media { .init(contract: contract) }
}

extension Amazon.SellingPartner.APlusContent.Path.Media {
    public func create(
        mediaType: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Create.MediaType,
        uploadDestinationId: String? = nil,
        mediaId: String? = nil,
        title: String? = nil,
        descriptions: [Amazon.SellingPartner.APlusContent.Description]? = nil,
        relatedMedia: [Amazon.SellingPartner.APlusContent.RelatedMediaInput]? = nil
    ) async throws(Amazon.SellingPartner.APlusContent.Failure) -> Amazon.SellingPartner.APlusContent.CreateMediaResponse {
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
        descriptions: [Amazon.SellingPartner.APlusContent.Description]? = nil,
        relatedMedia: [Amazon.SellingPartner.APlusContent.RelatedMediaInput]? = nil
    ) async throws(Amazon.SellingPartner.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.CreateHeaders, Amazon.SellingPartner.APlusContent.CreateMediaResponse>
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
