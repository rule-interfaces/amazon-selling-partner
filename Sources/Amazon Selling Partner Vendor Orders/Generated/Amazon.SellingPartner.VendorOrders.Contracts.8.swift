public import Amazon_Selling_Partner_Vendor_Orders_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.VendorOrders.Path {
    public struct PurchaseOrdersStatus: Sendable {
        package let contract: AmazonSellingPartnerVendorOrdersContracts.API
    }
}

extension Amazon.SellingPartner.VendorOrders.Path {
    public var purchaseOrdersStatus: Amazon.SellingPartner.VendorOrders.Path.PurchaseOrdersStatus { .init(contract: contract) }
}

extension Amazon.SellingPartner.VendorOrders.Path.PurchaseOrdersStatus {
    public func list(
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        purchaseOrderNumber: String? = nil,
        purchaseOrderStatus: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.PurchaseOrderStatus? = nil,
        itemConfirmationStatus: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.ItemConfirmationStatus? = nil,
        itemReceiveStatus: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.ItemReceiveStatus? = nil,
        orderingVendorCode: String? = nil,
        shipToPartyId: String? = nil
    ) async throws(Amazon.SellingPartner.VendorOrders.Failure) -> Amazon.SellingPartner.VendorOrders.GetPurchaseOrdersStatusResponse {
        try await self.contract.purchaseOrdersStatus.list(
            AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery(
                limit: limit,
                sortOrder: sortOrder,
                nextToken: nextToken,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                updatedAfter: updatedAfter,
                updatedBefore: updatedBefore,
                purchaseOrderNumber: purchaseOrderNumber,
                purchaseOrderStatus: purchaseOrderStatus,
                itemConfirmationStatus: itemConfirmationStatus,
                itemReceiveStatus: itemReceiveStatus,
                orderingVendorCode: orderingVendorCode,
                shipToPartyId: shipToPartyId
            )
        ).body
    }

    public func listReply(
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        purchaseOrderNumber: String? = nil,
        purchaseOrderStatus: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.PurchaseOrderStatus? = nil,
        itemConfirmationStatus: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.ItemConfirmationStatus? = nil,
        itemReceiveStatus: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery.ItemReceiveStatus? = nil,
        orderingVendorCode: String? = nil,
        shipToPartyId: String? = nil
    ) async throws(Amazon.SellingPartner.VendorOrders.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Reply.ListHeaders, Amazon.SellingPartner.VendorOrders.GetPurchaseOrdersStatusResponse>
    {
        try await self.contract.purchaseOrdersStatus.list(
            AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.Request.ListQuery(
                limit: limit,
                sortOrder: sortOrder,
                nextToken: nextToken,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                updatedAfter: updatedAfter,
                updatedBefore: updatedBefore,
                purchaseOrderNumber: purchaseOrderNumber,
                purchaseOrderStatus: purchaseOrderStatus,
                itemConfirmationStatus: itemConfirmationStatus,
                itemReceiveStatus: itemReceiveStatus,
                orderingVendorCode: orderingVendorCode,
                shipToPartyId: shipToPartyId
            )
        )
    }
}
