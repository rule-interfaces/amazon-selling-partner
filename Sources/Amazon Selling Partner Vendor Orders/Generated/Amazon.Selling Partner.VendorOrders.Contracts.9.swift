public import Amazon_Selling_Partner_Vendor_Orders_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorOrders.Path {
    public struct PurchaseOrder: Sendable {
        package let contract: AmazonSellingPartnerVendorOrdersContracts.API
        package let purchaseOrderNumber: String
    }
}

extension Amazon.`Selling Partner`.VendorOrders.Path {
    public func purchaseOrder(_ purchaseOrderNumber: String) -> Amazon.`Selling Partner`.VendorOrders.Path.PurchaseOrder { .init(contract: contract, purchaseOrderNumber: purchaseOrderNumber) }
}

extension Amazon.`Selling Partner`.VendorOrders.Path.PurchaseOrder {
    public func get() async throws(Amazon.`Selling Partner`.VendorOrders.Failure) -> Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrderResponse {
        try await self.contract.purchaseOrders.get(purchaseOrderNumber: self.purchaseOrderNumber).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.VendorOrders.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Reply.GetHeaders, Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrderResponse>
    {
        try await self.contract.purchaseOrders.get(purchaseOrderNumber: self.purchaseOrderNumber)
    }
}
