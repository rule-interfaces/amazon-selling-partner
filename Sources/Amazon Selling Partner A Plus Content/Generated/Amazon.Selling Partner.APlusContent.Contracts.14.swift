public import Amazon_Selling_Partner_A_Plus_Content_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.APlusContent.Path {
    public struct MediaItem: Sendable {
        package let contract: AmazonSellingPartnerAPlusContentContracts.API
        package let mediaId: String
    }
}

extension Amazon.`Selling Partner`.APlusContent.Path {
    public func mediaItem(_ mediaId: String) -> Amazon.`Selling Partner`.APlusContent.Path.MediaItem { .init(contract: contract, mediaId: mediaId) }
}

extension Amazon.`Selling Partner`.APlusContent.Path.MediaItem {
    public func get(associatedMediaId: String? = nil) async throws(Amazon.`Selling Partner`.APlusContent.Failure) -> Amazon.`Selling Partner`.APlusContent.GetMediaResponse {
        try await self.contract.media.get(mediaId: self.mediaId, AmazonSellingPartnerAPlusContentContracts.API.Media.Request.GetQuery(associatedMediaId: associatedMediaId)).body
    }

    public func update(
        associatedMediaId: String? = nil,
        title: String? = nil,
        descriptions: [Amazon.`Selling Partner`.APlusContent.Description]? = nil
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure) -> Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse {
        try await self.contract.media.update(
            mediaId: self.mediaId,
            AmazonSellingPartnerAPlusContentContracts.API.Media.Request.UpdateQuery(associatedMediaId: associatedMediaId),
            AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Update(title: title, descriptions: descriptions)
        ).body
    }

    public func getReply(
        associatedMediaId: String? = nil
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.GetHeaders, Amazon.`Selling Partner`.APlusContent.GetMediaResponse>
    {
        try await self.contract.media.get(mediaId: self.mediaId, AmazonSellingPartnerAPlusContentContracts.API.Media.Request.GetQuery(associatedMediaId: associatedMediaId))
    }

    public func updateReply(
        associatedMediaId: String? = nil,
        title: String? = nil,
        descriptions: [Amazon.`Selling Partner`.APlusContent.Description]? = nil
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.UpdateHeaders, Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse>
    {
        try await self.contract.media.update(
            mediaId: self.mediaId,
            AmazonSellingPartnerAPlusContentContracts.API.Media.Request.UpdateQuery(associatedMediaId: associatedMediaId),
            AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Update(title: title, descriptions: descriptions)
        )
    }
}
