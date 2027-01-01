public import Amazon_Selling_Partner_Feeds_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.Feeds.Path {
    public struct Feeds: Sendable {
        package let contract: AmazonSellingPartnerFeedsContracts.API
    }
}

extension Amazon.`Selling Partner`.Feeds.Path {
    public var feeds: Amazon.`Selling Partner`.Feeds.Path.Feeds { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Feeds.Path.Feeds {
    public func list(
        feedTypes: Amazon.`Selling Partner`.Feeds.Joined<String>? = nil,
        marketplaceIds: Amazon.`Selling Partner`.Feeds.Joined<String>? = nil,
        pageSize: Int64? = nil,
        processingStatuses: Amazon.`Selling Partner`.Feeds.Joined<AmazonSellingPartnerFeedsContracts.API.Feeds.Request.ListQuery.ProcessingStatuses>? = nil,
        createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.Feeds.Failure) -> Amazon.`Selling Partner`.Feeds.GetFeedsResponse {
        try await self.contract.feeds.list(
            AmazonSellingPartnerFeedsContracts.API.Feeds.Request.ListQuery(
                feedTypes: feedTypes,
                marketplaceIds: marketplaceIds,
                pageSize: pageSize,
                processingStatuses: processingStatuses,
                createdSince: createdSince,
                createdUntil: createdUntil,
                nextToken: nextToken
            )
        ).body
    }

    public func create(
        feedType: String,
        marketplaceIds: [String],
        inputFeedDocumentId: String,
        feedOptions: [String: String]? = nil
    ) async throws(Amazon.`Selling Partner`.Feeds.Failure) -> Amazon.`Selling Partner`.Feeds.CreateFeedResponse {
        try await self.contract.feeds.create(
            AmazonSellingPartnerFeedsContracts.API.Feeds.Request.Create(feedType: feedType, marketplaceIds: marketplaceIds, inputFeedDocumentId: inputFeedDocumentId, feedOptions: feedOptions)
        ).body
    }

    public func listReply(
        feedTypes: Amazon.`Selling Partner`.Feeds.Joined<String>? = nil,
        marketplaceIds: Amazon.`Selling Partner`.Feeds.Joined<String>? = nil,
        pageSize: Int64? = nil,
        processingStatuses: Amazon.`Selling Partner`.Feeds.Joined<AmazonSellingPartnerFeedsContracts.API.Feeds.Request.ListQuery.ProcessingStatuses>? = nil,
        createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.Feeds.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.ListHeaders, Amazon.`Selling Partner`.Feeds.GetFeedsResponse> {
        try await self.contract.feeds.list(
            AmazonSellingPartnerFeedsContracts.API.Feeds.Request.ListQuery(
                feedTypes: feedTypes,
                marketplaceIds: marketplaceIds,
                pageSize: pageSize,
                processingStatuses: processingStatuses,
                createdSince: createdSince,
                createdUntil: createdUntil,
                nextToken: nextToken
            )
        )
    }

    public func createReply(
        feedType: String,
        marketplaceIds: [String],
        inputFeedDocumentId: String,
        feedOptions: [String: String]? = nil
    ) async throws(Amazon.`Selling Partner`.Feeds.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerFeedsContracts.API.Feeds.Reply.CreateHeaders, Amazon.`Selling Partner`.Feeds.CreateFeedResponse> {
        try await self.contract.feeds.create(
            AmazonSellingPartnerFeedsContracts.API.Feeds.Request.Create(feedType: feedType, marketplaceIds: marketplaceIds, inputFeedDocumentId: inputFeedDocumentId, feedOptions: feedOptions)
        )
    }
}
