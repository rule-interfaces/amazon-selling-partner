public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path {
    public struct PackingSlip: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API
        package let purchaseOrderNumber: String
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path {
    public func packingSlip(_ purchaseOrderNumber: String) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path.PackingSlip {
        .init(contract: contract, purchaseOrderNumber: purchaseOrderNumber)
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path.PackingSlip {
    public func get() async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PackingSlip {
        try await self.contract.packingSlips.get(purchaseOrderNumber: self.purchaseOrderNumber).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.PackingSlips.Reply.GetHeaders, Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PackingSlip>
    {
        try await self.contract.packingSlips.get(purchaseOrderNumber: self.purchaseOrderNumber)
    }
}
