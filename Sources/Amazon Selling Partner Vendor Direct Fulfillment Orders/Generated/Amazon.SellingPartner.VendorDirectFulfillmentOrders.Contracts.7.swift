public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders.Path {
    public struct PurchaseOrder: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API
        package let purchaseOrderNumber: String
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders.Path {
    public func purchaseOrder(_ purchaseOrderNumber: String) -> Amazon.SellingPartner.VendorDirectFulfillmentOrders.Path.PurchaseOrder {
        .init(contract: contract, purchaseOrderNumber: purchaseOrderNumber)
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders.Path.PurchaseOrder {
    public func get() async throws(Amazon.SellingPartner.VendorDirectFulfillmentOrders.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentOrders.Order {
        try await self.contract.purchaseOrders.get(purchaseOrderNumber: self.purchaseOrderNumber).body
    }

    public func getReply() async throws(Amazon.SellingPartner.VendorDirectFulfillmentOrders.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Reply.GetHeaders, Amazon.SellingPartner.VendorDirectFulfillmentOrders.Order>
    {
        try await self.contract.purchaseOrders.get(purchaseOrderNumber: self.purchaseOrderNumber)
    }
}
