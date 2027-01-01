public import Amazon_Selling_Partner_Action_Items_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.ActionItems.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerActionItemsContracts.API
    }
}

extension Amazon.`Selling Partner`.ActionItems.Path {
    public var items: Amazon.`Selling Partner`.ActionItems.Path.Items { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.ActionItems.Path.Items {
    public func list(
        statuses: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.Statuses>? = nil,
        classifications: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.Classifications>? = nil,
        typeDefinitionIds: Amazon.`Selling Partner`.ActionItems.Joined<String>? = nil,
        marketplaceIds: Amazon.`Selling Partner`.ActionItems.Joined<String>? = nil,
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        includedData: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.IncludedData>? = nil,
        sortBy: AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.SortBy? = nil,
        sortOrder: AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.SortOrder? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        locale: String? = nil
    ) async throws(Amazon.`Selling Partner`.ActionItems.Failure) -> Amazon.`Selling Partner`.ActionItems.ListActionItemsResponse {
        try await self.contract.items.list(
            AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery(
                statuses: statuses,
                classifications: classifications,
                typeDefinitionIds: typeDefinitionIds,
                marketplaceIds: marketplaceIds,
                updatedAfter: updatedAfter,
                updatedBefore: updatedBefore,
                includedData: includedData,
                sortBy: sortBy,
                sortOrder: sortOrder,
                pageSize: pageSize,
                pageToken: pageToken,
                locale: locale
            )
        ).body
    }

    public func listReply(
        statuses: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.Statuses>? = nil,
        classifications: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.Classifications>? = nil,
        typeDefinitionIds: Amazon.`Selling Partner`.ActionItems.Joined<String>? = nil,
        marketplaceIds: Amazon.`Selling Partner`.ActionItems.Joined<String>? = nil,
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        includedData: Amazon.`Selling Partner`.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.IncludedData>? = nil,
        sortBy: AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.SortBy? = nil,
        sortOrder: AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery.SortOrder? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        locale: String? = nil
    ) async throws(Amazon.`Selling Partner`.ActionItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerActionItemsContracts.API.Items.Reply.ListHeaders, Amazon.`Selling Partner`.ActionItems.ListActionItemsResponse>
    {
        try await self.contract.items.list(
            AmazonSellingPartnerActionItemsContracts.API.Items.Request.ListQuery(
                statuses: statuses,
                classifications: classifications,
                typeDefinitionIds: typeDefinitionIds,
                marketplaceIds: marketplaceIds,
                updatedAfter: updatedAfter,
                updatedBefore: updatedBefore,
                includedData: includedData,
                sortBy: sortBy,
                sortOrder: sortOrder,
                pageSize: pageSize,
                pageToken: pageToken,
                locale: locale
            )
        )
    }
}
