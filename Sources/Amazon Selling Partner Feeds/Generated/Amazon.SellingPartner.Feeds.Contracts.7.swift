public import Amazon_Selling_Partner_Feeds_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Feeds.Path {
    public struct Feed: Sendable {
        package let contract: AmazonSellingPartnerFeedsContracts.API
        package let feedId: String
    }
}

extension Amazon.SellingPartner.Feeds.Path {
    public func feed(_ feedId: String) -> Amazon.SellingPartner.Feeds.Path.Feed { .init(contract: contract, feedId: feedId) }
}

extension Amazon.SellingPartner.Feeds.Path.Feed {
    public func get() async throws(Amazon.SellingPartner.Feeds.Failure) -> Amazon.SellingPartner.Feeds.Feed { try await self.contract.feeds.get(feedId: self.feedId).body }

    public func cancel() async throws(Amazon.SellingPartner.Feeds.Failure) { _ = try await self.contract.feeds.cancel(feedId: self.feedId) }

    public func getReply() async throws(Amazon.SellingPartner.Feeds.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.GetHeaders, Amazon.SellingPartner.Feeds.Feed> {
        try await self.contract.feeds.get(feedId: self.feedId)
    }

    public func cancelReply() async throws(Amazon.SellingPartner.Feeds.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.CancelHeaders, HTTP.Reply.Nothing> {
        try await self.contract.feeds.cancel(feedId: self.feedId)
    }
}
