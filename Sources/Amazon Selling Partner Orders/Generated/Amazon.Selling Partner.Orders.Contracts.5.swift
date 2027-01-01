public import Amazon_Selling_Partner_Orders_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.Orders.Path {
    public struct Orders: Sendable {
        package let contract: AmazonSellingPartnerOrdersContracts.API
    }
}

extension Amazon.`Selling Partner`.Orders.Path {
    public var orders: Amazon.`Selling Partner`.Orders.Path.Orders { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Orders.Path.Orders {
    public func list(
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        fulfillmentStatuses: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfillmentStatuses>? = nil,
        marketplaceIds: Amazon.`Selling Partner`.Orders.Joined<String>? = nil,
        fulfilledBy: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfilledBy>? = nil,
        maxResultsPerPage: Int64? = nil,
        paginationToken: String? = nil,
        includedData: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.IncludedData>? = nil
    ) async throws(Amazon.`Selling Partner`.Orders.Failure) -> Amazon.`Selling Partner`.Orders.SearchOrdersResponse {
        try await self.contract.orders.list(
            AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery(
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                lastUpdatedAfter: lastUpdatedAfter,
                lastUpdatedBefore: lastUpdatedBefore,
                fulfillmentStatuses: fulfillmentStatuses,
                marketplaceIds: marketplaceIds,
                fulfilledBy: fulfilledBy,
                maxResultsPerPage: maxResultsPerPage,
                paginationToken: paginationToken,
                includedData: includedData
            )
        ).body
    }

    public func listReply(
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        fulfillmentStatuses: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfillmentStatuses>? = nil,
        marketplaceIds: Amazon.`Selling Partner`.Orders.Joined<String>? = nil,
        fulfilledBy: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfilledBy>? = nil,
        maxResultsPerPage: Int64? = nil,
        paginationToken: String? = nil,
        includedData: Amazon.`Selling Partner`.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.IncludedData>? = nil
    ) async throws(Amazon.`Selling Partner`.Orders.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerOrdersContracts.API.Orders.Reply.ListHeaders, Amazon.`Selling Partner`.Orders.SearchOrdersResponse>
    {
        try await self.contract.orders.list(
            AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery(
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                lastUpdatedAfter: lastUpdatedAfter,
                lastUpdatedBefore: lastUpdatedBefore,
                fulfillmentStatuses: fulfillmentStatuses,
                marketplaceIds: marketplaceIds,
                fulfilledBy: fulfilledBy,
                maxResultsPerPage: maxResultsPerPage,
                paginationToken: paginationToken,
                includedData: includedData
            )
        )
    }
}
