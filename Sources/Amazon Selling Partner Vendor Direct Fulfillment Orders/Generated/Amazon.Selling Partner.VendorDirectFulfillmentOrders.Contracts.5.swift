public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Path {
    public struct PurchaseOrders: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Path {
    public var purchaseOrders: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Path.PurchaseOrders { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Path.PurchaseOrders {
    public func list(
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        shipFromPartyId: String? = nil,
        status: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery.Status? = nil,
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil,
        includeDetails: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.OrderList {
        try await self.contract.purchaseOrders.list(
            AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery(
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
        status: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery.Status? = nil,
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil,
        includeDetails: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply.ListHeaders, Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.OrderList>
    {
        try await self.contract.purchaseOrders.list(
            AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Request.ListQuery(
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
