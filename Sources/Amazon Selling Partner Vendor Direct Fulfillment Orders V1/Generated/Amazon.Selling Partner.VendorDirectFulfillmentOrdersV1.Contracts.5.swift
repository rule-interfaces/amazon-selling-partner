public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders_V1_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Path {
    public struct PurchaseOrders: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Path {
    public var purchaseOrders: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Path.PurchaseOrders { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Path.PurchaseOrders {
    public func list(
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        shipFromPartyId: String? = nil,
        status: AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.PurchaseOrders.Request.ListQuery.Status? = nil,
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.PurchaseOrders.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil,
        includeDetails: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.GetOrdersResponse {
        try await self.contract.purchaseOrders.list(
            AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.PurchaseOrders.Request.ListQuery(
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                shipFromPartyId: shipFromPartyId,
                status: status,
                limit: limit,
                sortOrder: sortOrder,
                nextToken: nextToken,
                includeDetails: includeDetails
            )
        ).body
    }

    public func listReply(
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        shipFromPartyId: String? = nil,
        status: AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.PurchaseOrders.Request.ListQuery.Status? = nil,
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.PurchaseOrders.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil,
        includeDetails: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.PurchaseOrders.Reply.ListHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.GetOrdersResponse
        >
    {
        try await self.contract.purchaseOrders.list(
            AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.PurchaseOrders.Request.ListQuery(
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                shipFromPartyId: shipFromPartyId,
                status: status,
                limit: limit,
                sortOrder: sortOrder,
                nextToken: nextToken,
                includeDetails: includeDetails
            )
        )
    }
}
