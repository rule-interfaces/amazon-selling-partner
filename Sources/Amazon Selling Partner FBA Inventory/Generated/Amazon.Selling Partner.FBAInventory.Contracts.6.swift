public import Amazon_Selling_Partner_FBA_Inventory_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.FBAInventory.Path {
    public struct Summaries: Sendable {
        package let contract: AmazonSellingPartnerFBAInventoryContracts.API
    }
}

extension Amazon.`Selling Partner`.FBAInventory.Path {
    public var summaries: Amazon.`Selling Partner`.FBAInventory.Path.Summaries { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FBAInventory.Path.Summaries {
    public func list(
        granularityId: String,
        marketplaceIds: Amazon.`Selling Partner`.FBAInventory.Joined<String>,
        details: Bool? = nil,
        startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sellerSkus: Amazon.`Selling Partner`.FBAInventory.Joined<String>? = nil,
        sellerSku: String? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FBAInventory.Failure) -> Amazon.`Selling Partner`.FBAInventory.GetInventorySummariesResponse {
        try await self.contract.summaries.list(
            AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Request.ListQuery(
                granularityId: granularityId,
                marketplaceIds: marketplaceIds,
                details: details,
                startDateTime: startDateTime,
                sellerSkus: sellerSkus,
                sellerSku: sellerSku,
                nextToken: nextToken
            )
        ).body
    }

    public func listReply(
        granularityId: String,
        marketplaceIds: Amazon.`Selling Partner`.FBAInventory.Joined<String>,
        details: Bool? = nil,
        startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sellerSkus: Amazon.`Selling Partner`.FBAInventory.Joined<String>? = nil,
        sellerSku: String? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FBAInventory.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Reply.ListHeaders, Amazon.`Selling Partner`.FBAInventory.GetInventorySummariesResponse>
    {
        try await self.contract.summaries.list(
            AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Request.ListQuery(
                granularityId: granularityId,
                marketplaceIds: marketplaceIds,
                details: details,
                startDateTime: startDateTime,
                sellerSkus: sellerSkus,
                sellerSku: sellerSku,
                nextToken: nextToken
            )
        )
    }
}
