public import Amazon_Selling_Partner_Orders_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.Orders.Path {
    public struct Orders: Sendable {
        package let contract: AmazonSellingPartnerOrdersContracts.API
    }
}

extension Amazon.SellingPartner.Orders.Path {
    public var orders: Amazon.SellingPartner.Orders.Path.Orders { .init(contract: contract) }
}

extension Amazon.SellingPartner.Orders.Path.Orders {
    public func list(
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        fulfillmentStatuses: Amazon.SellingPartner.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfillmentStatuses>? = nil,
        marketplaceIds: Amazon.SellingPartner.Orders.Joined<String>? = nil,
        fulfilledBy: Amazon.SellingPartner.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfilledBy>? = nil,
        maxResultsPerPage: Int64? = nil,
        paginationToken: String? = nil,
        includedData: Amazon.SellingPartner.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.IncludedData>? = nil
    ) async throws(Amazon.SellingPartner.Orders.Failure) -> Amazon.SellingPartner.Orders.SearchOrdersResponse {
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
        fulfillmentStatuses: Amazon.SellingPartner.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfillmentStatuses>? = nil,
        marketplaceIds: Amazon.SellingPartner.Orders.Joined<String>? = nil,
        fulfilledBy: Amazon.SellingPartner.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.FulfilledBy>? = nil,
        maxResultsPerPage: Int64? = nil,
        paginationToken: String? = nil,
        includedData: Amazon.SellingPartner.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.ListQuery.IncludedData>? = nil
    ) async throws(Amazon.SellingPartner.Orders.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerOrdersContracts.API.Orders.Reply.ListHeaders, Amazon.SellingPartner.Orders.SearchOrdersResponse> {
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
