public import Amazon_Selling_Partner_A_Plus_Content_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.APlusContent.Path {
    public struct MediaItem: Sendable {
        package let contract: AmazonSellingPartnerAPlusContentContracts.API
        package let mediaId: String
    }
}

extension Amazon.SellingPartner.APlusContent.Path {
    public func mediaItem(_ mediaId: String) -> Amazon.SellingPartner.APlusContent.Path.MediaItem { .init(contract: contract, mediaId: mediaId) }
}

extension Amazon.SellingPartner.APlusContent.Path.MediaItem {
    public func get(associatedMediaId: String? = nil) async throws(Amazon.SellingPartner.APlusContent.Failure) -> Amazon.SellingPartner.APlusContent.GetMediaResponse {
        try await self.contract.media.get(mediaId: self.mediaId, AmazonSellingPartnerAPlusContentContracts.API.Media.Request.GetQuery(associatedMediaId: associatedMediaId)).body
    }

    public func update(
        _ query: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.UpdateQuery,
        _ request: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Update
    ) async throws(Amazon.SellingPartner.APlusContent.Failure) -> Amazon.SellingPartner.APlusContent.UpdateMediaResponse {
        try await self.contract.media.update(mediaId: self.mediaId, query, request).body
    }

    public func getReply(
        associatedMediaId: String? = nil
    ) async throws(Amazon.SellingPartner.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.GetHeaders, Amazon.SellingPartner.APlusContent.GetMediaResponse>
    {
        try await self.contract.media.get(mediaId: self.mediaId, AmazonSellingPartnerAPlusContentContracts.API.Media.Request.GetQuery(associatedMediaId: associatedMediaId))
    }

    public func updateReply(
        _ query: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.UpdateQuery,
        _ request: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Update
    ) async throws(Amazon.SellingPartner.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.UpdateHeaders, Amazon.SellingPartner.APlusContent.UpdateMediaResponse>
    {
        try await self.contract.media.update(mediaId: self.mediaId, query, request)
    }
}
