public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders_V1_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Path {
    public struct PurchaseOrder: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API
        package let purchaseOrderNumber: String
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Path {
    public func purchaseOrder(_ purchaseOrderNumber: String) -> Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Path.PurchaseOrder {
        .init(contract: contract, purchaseOrderNumber: purchaseOrderNumber)
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Path.PurchaseOrder {
    public func get() async throws(Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.GetOrderResponse {
        try await self.contract.purchaseOrders.get(purchaseOrderNumber: self.purchaseOrderNumber).body
    }

    public func getReply() async throws(Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.PurchaseOrders.Reply.GetHeaders, Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.GetOrderResponse>
    {
        try await self.contract.purchaseOrders.get(purchaseOrderNumber: self.purchaseOrderNumber)
    }
}
