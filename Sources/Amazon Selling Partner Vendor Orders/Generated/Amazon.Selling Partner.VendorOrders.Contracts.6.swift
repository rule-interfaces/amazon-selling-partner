public import Amazon_Selling_Partner_Vendor_Orders_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.VendorOrders.Path {
    public struct PurchaseOrders: Sendable {
        package let contract: AmazonSellingPartnerVendorOrdersContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorOrders.Path {
    public var purchaseOrders: Amazon.`Selling Partner`.VendorOrders.Path.PurchaseOrders { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorOrders.Path.PurchaseOrders {
    public func list(
        limit: Int64? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortOrder: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil,
        includeDetails: String? = nil,
        changedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        changedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        poItemState: String? = nil,
        isPoChanged: String? = nil,
        purchaseOrderState: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery.PurchaseOrderState? = nil,
        orderingVendorCode: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorOrders.Failure) -> Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrdersResponse {
        try await self.contract.purchaseOrders.list(
            AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery(
                limit: limit,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                sortOrder: sortOrder,
                nextToken: nextToken,
                includeDetails: includeDetails,
                changedAfter: changedAfter,
                changedBefore: changedBefore,
                poItemState: poItemState,
                isPoChanged: isPoChanged,
                purchaseOrderState: purchaseOrderState,
                orderingVendorCode: orderingVendorCode
            )
        ).body
    }

    public func listReply(
        limit: Int64? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortOrder: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil,
        includeDetails: String? = nil,
        changedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        changedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        poItemState: String? = nil,
        isPoChanged: String? = nil,
        purchaseOrderState: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery.PurchaseOrderState? = nil,
        orderingVendorCode: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorOrders.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply.ListHeaders, Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrdersResponse>
    {
        try await self.contract.purchaseOrders.list(
            AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Request.ListQuery(
                limit: limit,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                sortOrder: sortOrder,
                nextToken: nextToken,
                includeDetails: includeDetails,
                changedAfter: changedAfter,
                changedBefore: changedBefore,
                poItemState: poItemState,
                isPoChanged: isPoChanged,
                purchaseOrderState: purchaseOrderState,
                orderingVendorCode: orderingVendorCode
            )
        )
    }
}
